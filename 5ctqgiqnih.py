import psycopg2
from psycopg2 import sql
import random
import string

def connect_to_postgres(host, database, user, password, port=5432):
    """
    Connect to PostgreSQL database
    
    Args:
        host (str): Database host
        database (str): Database name
        user (str): Username
        password (str): Password
        port (int): Port number (default 5432)
    
    Returns:
        connection: PostgreSQL connection object
    """
    try:
        connection = psycopg2.connect(
            host=host,
            database=database,
            user=user,
            password=password,
            port=port
        )
        print("Successfully connected to PostgreSQL database")
        return connection
    except psycopg2.Error as e:
        print(f"Error connecting to PostgreSQL: {e}")
        return None

def close_connection(connection):
    """
    Close the PostgreSQL connection
    
    Args:
        connection: PostgreSQL connection object
    """
    if connection:
        connection.close()
        print("PostgreSQL connection closed")

# Example usage
if __name__ == "__main__":
    # Database connection parameters - replace with your actual values
    DB_HOST = "localhost"  # Replace with your host
    DB_NAME = "your_database"  # Replace with your database name
    DB_USER = "your_username"  # Replace with your username
    DB_PASSWORD = "your_password"  # Replace with your password
    DB_PORT = 5432  # Default PostgreSQL port
    
    # Connect to the database
    conn = connect_to_postgres(DB_HOST, DB_NAME, DB_USER, DB_PASSWORD, DB_PORT)
    
    if conn:
        # Example: Execute a simple query
        cursor = conn.cursor()
        cursor.execute("SELECT version();")
        db_version = cursor.fetchone()
        print(f"PostgreSQL version: {db_version[0]}")
        
        # Close cursor and connection
        cursor.close()
        close_connection(conn)