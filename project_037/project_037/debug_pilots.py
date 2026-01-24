import mysql.connector
from datetime import datetime

mydb = mysql.connector.connect(
    host="localhost",
    user="root",
    password="root",
    database="flytau"
)
cursor = mydb.cursor()

# Simulate new flight params
origin = "TLV"
new_flight_departure_dt = datetime(2026, 6, 1, 10, 0)  # Far future date
is_long_flight = True  # TLV-BKK is long

print(f"Checking pilots for flight from {origin} on {new_flight_departure_dt}")
print(f"Long flight: {is_long_flight}")
print()

# Get all pilots (with certification if long flight)
if is_long_flight:
    cursor.execute("SELECT pilot_id, first_name, last_name FROM pilots WHERE certification = TRUE")
else:
    cursor.execute("SELECT pilot_id, first_name, last_name FROM pilots")
pilots = cursor.fetchall()
print(f"Found {len(pilots)} pilots with required certification")

for pilot_id, first_name, last_name in pilots:
    print(f"\n--- Pilot {pilot_id}: {first_name} {last_name} ---")
    
    # Check 1: Any flights AFTER the new flight?
    cursor.execute("""
        SELECT COUNT(*)
        FROM pilots_in_flight pf
        JOIN flights f ON pf.flight_id = f.flight_id
        WHERE pf.pilot_id = %s
          AND f.flight_status NOT IN ('cancelled')
          AND CONCAT(f.departure_date, ' ', f.departure_time) > %s
    """, (pilot_id, new_flight_departure_dt))
    future_flights = cursor.fetchone()[0]
    print(f"  Future flights after {new_flight_departure_dt}: {future_flights}")
    if future_flights > 0:
        print("  -> EXCLUDED (has future flights)")
        continue
    
    # Check 2: Last location
    cursor.execute("""
        SELECT f.flight_id, f.destination_airport_id, f.arrival_date, f.arrival_time
        FROM pilots_in_flight pf
        JOIN flights f ON pf.flight_id = f.flight_id
        WHERE pf.pilot_id = %s
          AND CONCAT(f.arrival_date, ' ', f.arrival_time) <= %s
        ORDER BY f.arrival_date DESC, f.arrival_time DESC
        LIMIT 1
    """, (pilot_id, new_flight_departure_dt))
    row = cursor.fetchone()
    
    if row:
        last_flight_id, last_location, arr_date, arr_time = row
        print(f"  Last flight: {last_flight_id}, arrived at {last_location} on {arr_date} {arr_time}")
    else:
        last_location = "TLV"
        print(f"  No previous flights, default location: TLV")
    
    if last_location == origin:
        print(f"  -> AVAILABLE")
    else:
        print(f"  -> EXCLUDED (location {last_location} != {origin})")

cursor.close()
mydb.close()
