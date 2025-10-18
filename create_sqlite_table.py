import sqlite3
import random
import string

# Generate a random table name
def generate_random_table_name():
    letters = string.ascii_lowercase
    return ''.join(random.choice(letters) for i in range(10))

# Connect to SQLite database (or create it if it doesn't exist)
conn = sqlite3.connect('example.db')
cursor = conn.cursor()

# Generate a random table name
table_name = generate_random_table_name()

# Create a table with the random name
create_table_query = f'''
CREATE TABLE {table_name} (
    id INTEGER PRIMARY KEY,
    name TEXT NOT NULL,
    age INTEGER,
    email TEXT UNIQUE
);
'''

cursor.execute(create_table_query)

# Commit the changes and close the connection
conn.commit()
conn.close()

print(f"Table '{table_name}' created successfully in 'example.db'")