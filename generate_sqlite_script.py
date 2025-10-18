import sqlite3
import random
import string

def generate_random_filename():
    return ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.py'

def create_script_content():
    return '''import sqlite3

def create_table():
    conn = sqlite3.connect('example.db')
    cursor = conn.cursor()
    
    cursor.execute("""CREATE TABLE IF NOT EXISTS users (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT NOT NULL,
        email TEXT UNIQUE NOT NULL,
        age INTEGER
    )""")
    
    conn.commit()
    print('Table created successfully!')
    conn.close()

if __name__ == '__main__':
    create_table()
'''

def main():
    filename = generate_random_filename()
    script_content = create_script_content()
    
    with open(filename, 'w') as f:
        f.write(script_content)
    
    print(f'Script saved to {filename}')

if __name__ == '__main__':
    main()