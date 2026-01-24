import mysql.connector

mydb = mysql.connector.connect(
    host="localhost",
    user="root",
    password="root",
    database="flytau"
)
cursor = mydb.cursor()

cursor.execute("SELECT pilot_id, first_name, certification FROM pilots")
pilots = cursor.fetchall()
print("Pilots:")
for p in pilots:
    print(f"  ID: {p[0]}, Name: {p[1]}, Certification: {p[2]}")

cursor.close()
mydb.close()
