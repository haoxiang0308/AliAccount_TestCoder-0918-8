import sqlite3
import random
import string

def create_sample_table():
    # Generate a random database name
    db_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.db'
    
    # Connect to SQLite database (creates it if it doesn't exist)
    conn = sqlite3.connect(db_name)
    cursor = conn.cursor()
    
    # Create a sample table
    table_name = 'users'
    cursor.execute(f'''
        CREATE TABLE {table_name} (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            name TEXT NOT NULL,
            email TEXT UNIQUE NOT NULL,
            age INTEGER,
            created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
        )
    ''')
    
    # Insert some sample data
    sample_data = [
        ('Alice Johnson', 'alice@example.com', 30),
        ('Bob Smith', 'bob@example.com', 25),
        ('Charlie Brown', 'charlie@example.com', 35)
    ]
    
    cursor.executemany('INSERT INTO users (name, email, age) VALUES (?, ?, ?)', sample_data)
    
    # Commit the changes and close the connection
    conn.commit()
    conn.close()
    
    print(f"Table 'users' created successfully in {db_name}")
    print(f"Sample data inserted.")

if __name__ == "__main__":
    create_sample_table()