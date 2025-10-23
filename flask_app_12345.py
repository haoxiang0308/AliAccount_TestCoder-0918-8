from flask import Flask, jsonify
import json
import random
import string

app = Flask(__name__)

# Generate a random route name
random_route = '/' + ''.join(random.choices(string.ascii_lowercase + string.digits, k=8))

@app.route('/')
def home():
    return f'<h1>Flask App with Random JSON Route</h1><p>Visit <a href="{random_route}">{random_route}</a> to see JSON data</p>'

@app.route(random_route)
def json_data():
    # Return some sample JSON data
    data = {
        'id': random.randint(1, 1000),
        'name': 'Sample Data',
        'items': ['item1', 'item2', 'item3'],
        'status': 'active',
        'timestamp': '2023-01-01T00:00:00Z'
    }
    return jsonify(data)

if __name__ == '__main__':
    app.run(debug=True)