import mysql.connector
from datetime import datetime, date

mydb = mysql.connector.connect(
    host="localhost",
    user="root",
    password="root",
    database="flytau"
)
cursor = mydb.cursor()

# Search params
origin = "London"
destination = "Tel Aviv"
search_date_str = "2026-02-18"
search_date = datetime.strptime(search_date_str, "%Y-%m-%d").date()
num_passengers = 1

print(f"Searching for {origin} -> {destination} on {search_date}...")

# 1. Check existing flights (Phase 1 of main.py)
query1 = """
    SELECT f.flight_id, f.flight_status, ao.city, ad.city, f.departure_date
    FROM flights f
    JOIN airports ao ON f.origin_airport_id = ao.airport_id
    JOIN airports ad ON f.destination_airport_id = ad.airport_id
    WHERE ao.city = %s
      AND ad.city = %s
      AND f.departure_date = %s
      AND f.flight_status IN ('active', 'full')
      AND TIMESTAMP(f.departure_date, f.departure_time) > NOW()
"""
cursor.execute(query1, (origin, destination, search_date))
flights = cursor.fetchall()
print("Phase 1 Results (Flight Existence):", flights)

if flights:
    flight_ids = [f[0] for f in flights]
    # 2. Check seat availability (Phase 2 of main.py)
    # Note: main.py uses %s for list injection, we mimic that manually here
    format_strings = ','.join(['%s'] * len(flight_ids))
    query2 = f"""
        SELECT f.flight_id
        FROM flights f
        JOIN seats s ON f.flight_id = s.flight_id
        WHERE f.flight_id IN ({format_strings})
          AND f.flight_status = 'active'
          AND s.availability = 'available'
        GROUP BY f.flight_id
        HAVING COUNT(*) >= %s
        ORDER BY f.departure_date, f.departure_time
    """
    # Construct params: ID list + num_passengers
    params = tuple(flight_ids + [num_passengers])
    
    cursor.execute(query2, params)
    available = cursor.fetchall()
    print("Phase 2 Results (With Seats):", available)

cursor.close()
mydb.close()
