import mysql.connector

mydb = mysql.connector.connect(
    host="localhost",
    user="root",
    password="root",
    database="flytau"
)
cursor = mydb.cursor()

# 1. Check Distinct Statuses
print("--- Distinct Stats ---")
cursor.execute("SELECT DISTINCT reservation_status FROM reservations")
print("Reservation Statuses:", [x[0] for x in cursor.fetchall()])

cursor.execute("SELECT DISTINCT flight_status FROM flights")
print("Flight Statuses:", [x[0] for x in cursor.fetchall()])

# 2. Audit Reservations
print("\n--- Reservation Audit ---")
query = """
    SELECT r.reservation_code, r.reservation_status, f.flight_status, 
           f.departure_date, f.departure_time,
           (TIMESTAMP(f.departure_date, f.departure_time) < NOW()) as is_past,
           (TIMESTAMP(f.departure_date, f.departure_time) > NOW()) as is_future
    FROM reservations r
    JOIN flights f ON r.flight_id = f.flight_id
    LIMIT 20
"""
cursor.execute(query)
rows = cursor.fetchall()
print(f"{'Code':<10} {'Res.Status':<20} {'Flt.Status':<20} {'Dep.Date':<12} {'Past?':<6} {'Future?':<6}")
for r in rows:
    dep_date = r[3]
    is_past = r[5]
    is_future = r[6]
    print(f"{r[0]:<10} {r[1]:<20} {r[2]:<20} {dep_date} {is_past:<6} {is_future:<6}")

cursor.close()
mydb.close()
