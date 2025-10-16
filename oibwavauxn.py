#!/usr/bin/env python3
"""
A Python script using PyMongo to insert a document into MongoDB.
This script connects to a MongoDB instance and inserts a sample document.
"""

from pymongo import MongoClient
import random
import string
from datetime import datetime

def generate_random_filename():
    """Generate a random filename with .py extension."""
    letters = string.ascii_lowercase
    random_name = ''.join(random.choice(letters) for i in range(10))
    return f"{random_name}.py"

def insert_document():
    """
    Connect to MongoDB and insert a sample document.
    Note: This example assumes MongoDB is running locally on default port 27017.
    For production use, you should use proper connection strings and credentials.
    """
    try:
        # Connect to MongoDB (assumes MongoDB is running locally)
        client = MongoClient('mongodb://localhost:27017/', serverSelectionTimeoutMS=3000)  # 3 second timeout
        
        # Test the connection
        client.admin.command('ping')
        print("Connected to MongoDB successfully!")
        
        # Create/use a database
        db = client['sample_database']
        
        # Create/use a collection
        collection = db['sample_collection']
        
        # Create a sample document to insert
        sample_document = {
            "name": "John Doe",
            "email": "john.doe@example.com",
            "age": 30,
            "city": "New York",
            "inserted_at": str(datetime.now())
        }
        
        # Insert the document
        result = collection.insert_one(sample_document)
        
        print(f"Document inserted with ID: {result.inserted_id}")
        
        # Close the connection
        client.close()
        
        return result.inserted_id
        
    except Exception as e:
        print(f"An error occurred while connecting to MongoDB or inserting document: {e}")
        print("Note: This script requires MongoDB to be running on localhost:27017")
        return None

def save_to_random_file():
    """Save this script to a randomly named file."""
    # Generate a random filename
    random_filename = generate_random_filename()
    print(f"Random filename generated: {random_filename}")
    
    # Get the content of this script
    with open(__file__, 'r') as original_file:
        script_content = original_file.read()
    
    # Write to the randomly named file
    with open(random_filename, 'w') as new_file:
        new_file.write(script_content)
    
    print(f"Script saved to {random_filename}")
    return random_filename

def main():
    """Main function to run the script."""
    print("Attempting to insert document using PyMongo...")
    inserted_id = insert_document()
    
    if inserted_id:
        print(f"Successfully inserted document with ID: {inserted_id}")
    else:
        print("Could not insert document (MongoDB may not be running)")
        print("However, we'll still create the random Python file as requested.")
    
    # Generate and save to random file regardless of MongoDB connection
    random_file = save_to_random_file()
    print(f"Completed. Created file: {random_file}")

if __name__ == "__main__":
    main()