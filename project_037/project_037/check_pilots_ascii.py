import mysql.connector

mydb = mysql.connector.connect(
    host="localhost",
    user="root",
    password="root",
    database="flytau"
)
cursor = mydb.cursor()

cursor.execute("SELECT pilot_id, certification FROM pilots")
pilots = cursor.fetchall()
print("Pilots (ID, Certification):")
for p in pilots:
    print(f"  {p[0]}: {p[1]}")

cursor.close()
mydb.close()
