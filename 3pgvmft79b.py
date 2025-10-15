from flask import Flask, jsonify

app = Flask(__name__)

@app.route('/data', methods=['GET'])
def get_data():
    """Route that returns JSON data"""
    data = {
        'message': 'Hello, this is JSON data from Flask!',
        'status': 'success',
        'data': {
            'id': 1,
            'name': 'Sample Data',
            'items': ['item1', 'item2', 'item3']
        }
    }
    return jsonify(data)

if __name__ == '__main__':
    app.run(debug=True)