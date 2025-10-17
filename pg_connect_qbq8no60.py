import psycopg2
from psycopg2 import sql
import sys

def connect_to_postgresql():
    """
    Connects to PostgreSQL database using psycopg2
    """
    try:
        # Database connection parameters
        connection = psycopg2.connect(
            host="localhost",          # Replace with your host
            database="your_database",  # Replace with your database name
            user="your_username",      # Replace with your username
            password="your_password",  # Replace with your password
            port="5432"               # Default PostgreSQL port
        )
        
        # Create a cursor object
        cursor = connection.cursor()
        
        # Execute a simple query to test the connection
        cursor.execute("SELECT version();")
        db_version = cursor.fetchone()
        print("Successfully connected to PostgreSQL!")
        print(f"PostgreSQL version: {db_version[0]}")
        
        return connection, cursor
        
    except psycopg2.Error as error:
        print(f"Error while connecting to PostgreSQL: {error}")
        return None, None

def close_connection(connection, cursor):
    """
    Closes the database connection and cursor
    """
    if cursor:
        cursor.close()
    if connection:
        connection.close()
        print("PostgreSQL connection is closed.")

if __name__ == "__main__":
    # Connect to PostgreSQL
    conn, cur = connect_to_postgresql()
    
    if conn and cur:
        # Perform database operations here
        
        # Close the connection
        close_connection(conn, cur)
    else:
        print("Failed to establish connection.")
        sys.exit(1)