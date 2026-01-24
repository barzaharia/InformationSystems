import mysql.connector

mydb = mysql.connector.connect(
    host="localhost",
    user="root",
    password="root",
    database="flytau"
)
cursor = mydb.cursor()

cursor.execute("SELECT city, CHAR_LENGTH(city) FROM airports WHERE airport_id='LHR'")
res = cursor.fetchone()
print(f"City: '{res[0]}', Length: {res[1]}")

cursor.close()
mydb.close()
