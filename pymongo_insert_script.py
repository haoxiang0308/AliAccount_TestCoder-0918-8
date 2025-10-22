import pymongo
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def insert_document_to_mongodb():
    """
    Connects to MongoDB and inserts a sample document
    NOTE: This example assumes MongoDB is running locally
    """
    try:
        # Connect to MongoDB (assumes MongoDB is running locally on default port 27017)
        client = pymongo.MongoClient("mongodb://localhost:27017/")
        
        # Create or access a database
        db = client["sample_database"]
        
        # Create or access a collection
        collection = db["sample_collection"]
        
        # Sample document to insert
        sample_document = {
            "name": "John Doe",
            "age": 30,
            "email": "john.doe@example.com",
            "city": "New York",
            "timestamp": pymongo.datetime.datetime.utcnow()
        }
        
        # Insert the document
        result = collection.insert_one(sample_document)
        
        print(f"Document inserted with ID: {result.inserted_id}")
        
        # Verify the insertion by finding the document
        inserted_doc = collection.find_one({"_id": result.inserted_id})
        print(f"Inserted document: {inserted_doc}")
        
        # Close the connection
        client.close()
        
        return result.inserted_id
        
    except pymongo.errors.ConnectionFailure:
        print("Could not connect to MongoDB. Please ensure MongoDB is running.")
        return None
    except Exception as e:
        print(f"An error occurred: {e}")
        return None

if __name__ == "__main__":
    print("Inserting document to MongoDB...")
    doc_id = insert_document_to_mongodb()
    
    if doc_id:
        print("Document successfully inserted!")
    else:
        print("Failed to insert document.")
        
    # Generate a random filename
    random_filename = generate_random_filename()
    print(f"Random filename generated: {random_filename}")