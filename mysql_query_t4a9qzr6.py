import mysql.connector
from mysql.connector import Error
import os
from dotenv import load_dotenv

# Load environment variables if .env file exists
load_dotenv()

def execute_select_query():
    """
    Executes a SELECT query on MySQL database
    """
    connection = None
    cursor = None
    
    try:
        # Database connection parameters
        host = os.getenv('DB_HOST', 'localhost')
        database = os.getenv('DB_NAME', 'your_database')
        user = os.getenv('DB_USER', 'your_username')
        password = os.getenv('DB_PASSWORD', 'your_password')
        port = os.getenv('DB_PORT', 3306)
        
        # Establish connection to MySQL
        connection = mysql.connector.connect(
            host=host,
            database=database,
            user=user,
            password=password,
            port=port
        )
        
        if connection.is_connected():
            print(f"Successfully connected to MySQL database: {database}")
            
            # Create cursor object
            cursor = connection.cursor()
            
            # Example SELECT query - you can modify this as needed
            select_query = "SELECT * FROM your_table_name LIMIT 10;"
            
            # Execute the SELECT query
            cursor.execute(select_query)
            
            # Fetch all records
            records = cursor.fetchall()
            
            # Get column names
            column_names = [desc[0] for desc in cursor.description]
            print(f"Column names: {column_names}")
            
            # Print the records
            print(f"Total number of rows: {cursor.rowcount}")
            print("\nRecords:")
            for row in records:
                print(row)
                
            return records
            
    except Error as e:
        print(f"Error while connecting to MySQL: {e}")
        
    finally:
        # Close connections
        if cursor:
            cursor.close()
        if connection and connection.is_connected():
            connection.close()
            print("MySQL connection is closed")

def execute_custom_select_query(query, params=None):
    """
    Executes a custom SELECT query on MySQL database with optional parameters
    
    Args:
        query (str): The SELECT query to execute
        params (tuple, optional): Parameters for the query
    
    Returns:
        list: The result of the query
    """
    connection = None
    cursor = None
    records = []
    
    try:
        # Database connection parameters
        host = os.getenv('DB_HOST', 'localhost')
        database = os.getenv('DB_NAME', 'your_database')
        user = os.getenv('DB_USER', 'your_username')
        password = os.getenv('DB_PASSWORD', 'your_password')
        port = os.getenv('DB_PORT', 3306)
        
        # Establish connection to MySQL
        connection = mysql.connector.connect(
            host=host,
            database=database,
            user=user,
            password=password,
            port=port
        )
        
        if connection.is_connected():
            cursor = connection.cursor(dictionary=True)  # Returns results as dictionaries
            if params:
                cursor.execute(query, params)
            else:
                cursor.execute(query)
                
            records = cursor.fetchall()
            
    except Error as e:
        print(f"Error while connecting to MySQL: {e}")
        
    finally:
        # Close connections
        if cursor:
            cursor.close()
        if connection and connection.is_connected():
            connection.close()
            
    return records

if __name__ == "__main__":
    print("Executing MySQL SELECT query...")
    results = execute_select_query()
    
    # Example of using the custom query function
    # custom_query = "SELECT * FROM users WHERE age > %s"
    # custom_results = execute_custom_select_query(custom_query, (18,))
    # print("Custom query results:", custom_results)