import mysql.connector

mydb = mysql.connector.connect(
    host="localhost",
    user="root",
    password="root",
    database="flytau"
)
cursor = mydb.cursor()

# Check Airports
cursor.execute("SELECT airport_id, city FROM airports WHERE airport_id IN ('LHR', 'TLV')")
print("Airports:", cursor.fetchall())

# Check Flight
flight_id = 'FL1706745605'
cursor.execute(f"SELECT flight_id, flight_status, departure_date FROM flights WHERE flight_id='{flight_id}'")
print("Flight:", cursor.fetchone())

# Check Seats
cursor.execute(f"SELECT COUNT(*) FROM seats WHERE flight_id='{flight_id}' AND availability='available'")
print("Available Seats:", cursor.fetchone()[0])

cursor.close()
mydb.close()
