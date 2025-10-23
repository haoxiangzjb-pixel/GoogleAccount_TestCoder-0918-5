#!/usr/bin/env python3
"""
PyMongo Insert Document Script
A randomly named script to insert a document into MongoDB.
"""

from pymongo import MongoClient
import random
import string
from datetime import datetime

def create_sample_document():
    """Creates a sample document with random data to insert into MongoDB."""
    doc_id = ''.join(random.choices(string.ascii_letters + string.digits, k=12))
    
    sample_doc = {
        "id": doc_id,
        "title": f"Sample Document {doc_id}",
        "data": {
            "value": random.randint(1, 1000),
            "category": random.choice(["A", "B", "C", "D"]),
            "tags": random.sample(["tag1", "tag2", "tag3", "tag4", "tag5"], k=3)
        },
        "created_at": datetime.now().isoformat(),
        "active": True
    }
    return sample_doc

def connect_and_insert():
    """Connects to MongoDB and inserts a document."""
    # Connection string for local MongoDB instance
    client = MongoClient('mongodb://localhost:27017/', serverSelectionTimeoutMS=5000)
    
    try:
        # Test the connection
        client.admin.command('ping')
        print("Connected to MongoDB successfully!")
        
        # Select database and collection
        database = client['test_database']
        collection = database['test_collection']
        
        # Create and insert document
        doc = create_sample_document()
        result = collection.insert_one(doc)
        
        print(f"Document inserted with ID: {result.inserted_id}")
        print(f"Document details: {doc}")
        
        # Close the connection
        client.close()
        print("Connection closed.")
        
        return result.inserted_id
        
    except Exception as error:
        print(f"Error occurred: {error}")
        if client:
            client.close()
        return None

if __name__ == "__main__":
    print("Starting PyMongo insert operation...")
    doc_id = connect_and_insert()
    if doc_id:
        print(f"Operation completed successfully. Document ID: {doc_id}")
    else:
        print("Operation failed.")