#!/usr/bin/env python3
"""
MySQL SELECT Query Script
This script connects to a MySQL database and executes a SELECT query.
"""

import mysql.connector
from mysql.connector import Error
import os
import sys


def connect_and_query():
    """
    Connect to MySQL database and execute a SELECT query
    """
    connection = None
    cursor = None
    
    try:
        # Database connection parameters
        # These can be modified based on your MySQL setup
        host = os.getenv('DB_HOST', 'localhost')
        database = os.getenv('DB_NAME', 'your_database_name')
        user = os.getenv('DB_USER', 'your_username')
        password = os.getenv('DB_PASSWORD', 'your_password')
        
        # Create connection
        connection = mysql.connector.connect(
            host=host,
            database=database,
            user=user,
            password=password
        )
        
        if connection.is_connected():
            print(f"Successfully connected to MySQL database: {database}")
            
            # Create cursor
            cursor = connection.cursor()
            
            # Execute a SELECT query (example - modify as needed)
            select_query = "SELECT * FROM information_schema.tables LIMIT 10;"
            cursor.execute(select_query)
            
            # Fetch results
            records = cursor.fetchall()
            
            print(f"Number of records fetched: {cursor.rowcount}")
            print("\nRecords:")
            
            # Get column names
            column_names = [desc[0] for desc in cursor.description]
            print("\t".join(column_names))
            
            # Print each row
            for row in records:
                print("\t".join(str(cell) for cell in row))
                
    except Error as e:
        print(f"Error while connecting to MySQL: {e}")
        return False
    
    finally:
        # Close connections
        if connection and connection.is_connected():
            if cursor:
                cursor.close()
            connection.close()
            print("MySQL connection is closed")
    
    return True


def main():
    """
    Main function to run the MySQL query
    """
    print("Starting MySQL SELECT query script...")
    success = connect_and_query()
    
    if success:
        print("Query executed successfully!")
        return 0
    else:
        print("Query execution failed!")
        return 1


if __name__ == "__main__":
    sys.exit(main())