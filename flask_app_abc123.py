from flask import Flask, jsonify
import json
import random
import string

app = Flask(__name__)

# Generate a random route name
random_route = '/' + ''.join(random.choices(string.ascii_lowercase + string.digits, k=8))

@app.route('/')
def home():
    return f"<h1>Flask App with JSON Route</h1><p>Visit <a href='{random_route}'>{random_route}</a> for JSON data</p>"

@app.route(random_route)
def get_json_data():
    # Sample JSON data
    data = {
        "message": "Hello, this is JSON data from Flask!",
        "status": "success",
        "data": {
            "id": 123,
            "name": "Sample Data",
            "items": ["item1", "item2", "item3"],
            "metadata": {
                "timestamp": "2023-10-18",
                "version": "1.0"
            }
        }
    }
    return jsonify(data)

if __name__ == '__main__':
    print(f"Random JSON route: {random_route}")
    app.run(debug=True, host='0.0.0.0', port=5000)