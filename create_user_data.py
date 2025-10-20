import json
import random
import string

# Define user data (mimicking Rust struct)
user_data = {
    "name": "John Doe",
    "age": 30
}

# Generate a random filename
random_filename = "user_data_" + ''.join(random.choices(string.ascii_lowercase + string.digits, k=8)) + ".json"

# Write the user data to the randomly named file
with open(random_filename, 'w') as f:
    json.dump(user_data, f, indent=2)

print(f"User data saved to file: {random_filename}")
print(json.dumps(user_data, indent=2))