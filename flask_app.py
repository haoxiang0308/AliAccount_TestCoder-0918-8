from flask import Flask, jsonify
import uuid

app = Flask(__name__)

@app.route('/data', methods=['GET'])
def get_data():
    # Generate a random ID for the response
    random_id = str(uuid.uuid4())
    
    # Create a sample JSON response
    data = {
        'id': random_id,
        'message': 'Hello, this is your JSON data!',
        'status': 'success',
        'items': [
            {'name': 'item1', 'value': 100},
            {'name': 'item2', 'value': 200}
        ]
    }
    
    return jsonify(data)

if __name__ == '__main__':
    app.run(debug=True)