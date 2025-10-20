# Demo script showing what would be inserted if MongoDB was available
# This script was generated with PyMongo functionality

demo_document = {
    "name": "John Doe",
    "age": 30,
    "email": "john.doe@example.com",
    "city": "New York",
    "random_id": ''.join(random.choices(string.ascii_letters + string.digits, k=8))
}

print("MongoDB connection not available, but here's what would be inserted:")
print(f"Demo document: {demo_document}")

# This script was saved as: 8srabnoj44.py
