import random
import string
from pymongo import MongoClient

def generate_random_filename():
    """Generate a random filename with .py extension"""
    letters = string.ascii_lowercase + string.digits
    random_name = ''.join(random.choice(letters) for i in range(10))
    return f"{random_name}.py"

def insert_document():
    """Connect to MongoDB and insert a sample document"""
    try:
        # Connect to MongoDB (assuming local installation)
        client = MongoClient('mongodb://localhost:27017/')
        
        # Create/access database
        db = client['sample_db']
        
        # Create/access collection
        collection = db['sample_collection']
        
        # Document to insert
        sample_document = {
            "name": "John Doe",
            "age": 30,
            "email": "john.doe@example.com",
            "city": "New York",
            "random_id": ''.join(random.choices(string.ascii_letters + string.digits, k=8))
        }
        
        # Insert the document
        result = collection.insert_one(sample_document)
        
        print(f"Document inserted with ID: {result.inserted_id}")
        
        # Close the connection
        client.close()
        
        return sample_document
        
    except Exception as e:
        print(f"An error occurred: {e}")
        return None

def create_script_file(document):
    """Create a new Python script with the inserted document info"""
    random_filename = generate_random_filename()
    
    script_content = f'''# Auto-generated script with inserted document info
# Document ID: {document.get('_id', 'N/A')}
# Inserted at: {document.get('timestamp', 'N/A')}

document_info = {document}

print("Sample document inserted successfully!")
print(f"Document: {{document_info}}")

# This script was saved as: {random_filename}
'''
    
    with open(random_filename, 'w') as file:
        file.write(script_content)
    
    print(f"Script saved as: {random_filename}")
    return random_filename

def create_demo_script():
    """Create a demo script file when MongoDB is not available"""
    random_filename = generate_random_filename()
    
    demo_content = f'''# Demo script showing what would be inserted if MongoDB was available
# This script was generated with PyMongo functionality

demo_document = {{
    "name": "John Doe",
    "age": 30,
    "email": "john.doe@example.com",
    "city": "New York",
    "random_id": ''.join(random.choices(string.ascii_letters + string.digits, k=8))
}}

print("MongoDB connection not available, but here's what would be inserted:")
print(f"Demo document: {{demo_document}}")

# This script was saved as: {random_filename}
'''
    
    with open(random_filename, 'w') as file:
        file.write(demo_content)
    
    print(f"Demo script saved as: {random_filename}")
    return random_filename

if __name__ == "__main__":
    print("Attempting to insert document using PyMongo...")
    inserted_doc = insert_document()
    
    if inserted_doc:
        # Add timestamp to the document
        import datetime
        inserted_doc['timestamp'] = str(datetime.datetime.now())
        
        # Create the randomly named script file
        script_filename = create_script_file(inserted_doc)
        print(f"Randomly named script created: {script_filename}")
    else:
        print("Failed to insert document to MongoDB, creating demo script instead...")
        demo_filename = create_demo_script()
        print(f"Demo script created: {demo_filename}")