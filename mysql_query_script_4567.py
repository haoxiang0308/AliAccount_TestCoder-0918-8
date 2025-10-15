import mysql.connector
import os

# Establish connection using environment variables for security
conn = mysql.connector.connect(
    host=os.getenv('DB_HOST', 'localhost'),
    user=os.getenv('DB_USER', 'your_username'),
    password=os.getenv('DB_PASSWORD', 'your_password'),
    database=os.getenv('DB_NAME', 'your_database')
)

cursor = conn.cursor()

# Execute the SELECT query
query = "SELECT * FROM your_table_name LIMIT 10;"  # Replace with your actual query
cursor.execute(query)

# Fetch all results
results = cursor.fetchall()

# Print results (or process them as needed)
for row in results:
    print(row)

# Close connections
cursor.close()
conn.close()