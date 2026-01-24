import mysql.connector

mydb = mysql.connector.connect(
    host="localhost",
    user="root",
    password="root",
    database="flytau"
)
cursor = mydb.cursor()

cursor.execute("DESCRIBE pilots")
print("Pilots table schema:")
for row in cursor.fetchall():
    print(f"  {row}")

print()
cursor.execute("SELECT pilot_id, certification, IF(certification=1, 'yes', 'no') FROM pilots LIMIT 5")
print("Sample certification data:")
for row in cursor.fetchall():
    print(f"  {row}")

cursor.close()
mydb.close()
