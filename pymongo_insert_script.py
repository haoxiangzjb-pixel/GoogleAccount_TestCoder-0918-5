import pymongo
import random
import string
import os
import datetime

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def insert_document():
    """Connect to MongoDB and insert a sample document"""
    try:
        # Connect to MongoDB (assuming default localhost connection)
        client = pymongo.MongoClient("mongodb://localhost:27017/")
        
        # Create or connect to a database
        db = client["sample_db"]
        
        # Create or connect to a collection
        collection = db["sample_collection"]
        
        # Create a sample document to insert
        sample_document = {
            "name": "John Doe",
            "age": 30,
            "email": "john.doe@example.com",
            "city": "New York",
            "timestamp": str(datetime.datetime.now()),
            "random_id": ''.join(random.choices(string.ascii_letters + string.digits, k=8))
        }
        
        # Insert the document
        result = collection.insert_one(sample_document)
        
        print(f"Document inserted with ID: {result.inserted_id}")
        
        # Close the connection
        client.close()
        
        return result.inserted_id
        
    except pymongo.errors.ConnectionFailure:
        print("Could not connect to MongoDB. Please make sure MongoDB is running.")
        # For demonstration purposes, we'll still create a random file even if MongoDB isn't available
        return "mock_id"
    except Exception as e:
        print(f"An error occurred: {e}")
        return None

def save_script_to_random_file():
    """Save this script to a randomly named file"""
    # Generate a random filename
    random_filename = generate_random_filename()
    
    # Read the content of the current script
    with open(__file__, 'r') as original_file:
        script_content = original_file.read()
    
    # Write the content to the new randomly named file
    with open(random_filename, 'w') as new_file:
        new_file.write(script_content)
    
    print(f"Script saved to: {random_filename}")
    return random_filename

if __name__ == "__main__":
    inserted_id = insert_document()
    
    if inserted_id:
        # Save this script to a randomly named file
        random_file = save_script_to_random_file()
        print(f"Process completed. Used ID: {inserted_id}")
    else:
        print("Script execution failed.")