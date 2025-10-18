import psycopg2
from psycopg2 import sql
import os
from typing import Optional

def connect_to_postgresql(
    host: str = "localhost",
    database: str = "postgres",
    user: str = "postgres",
    password: str = "password",
    port: str = "5432"
) -> Optional[psycopg2.extensions.connection]:
    """
    Connect to PostgreSQL database using psycopg2
    
    Args:
        host: Database host
        database: Database name
        user: Database user
        password: Database password
        port: Database port
    
    Returns:
        Connection object if successful, None otherwise
    """
    try:
        # Establish connection
        connection = psycopg2.connect(
            host=host,
            database=database,
            user=user,
            password=password,
            port=port
        )
        
        print("Successfully connected to PostgreSQL database!")
        
        # Create a cursor to perform database operations
        cursor = connection.cursor()
        
        # Execute a simple query to test the connection
        cursor.execute("SELECT version();")
        db_version = cursor.fetchone()
        print(f"PostgreSQL database version: {db_version[0]}")
        
        # Close cursor and return connection
        cursor.close()
        return connection
        
    except psycopg2.Error as e:
        print(f"Error connecting to PostgreSQL: {e}")
        return None

def close_connection(connection: Optional[psycopg2.extensions.connection]) -> None:
    """Close the PostgreSQL connection if it exists"""
    if connection:
        connection.close()
        print("PostgreSQL connection closed.")

# Example usage
if __name__ == "__main__":
    # You can set environment variables for security
    db_host = os.getenv("DB_HOST", "localhost")
    db_name = os.getenv("DB_NAME", "postgres")
    db_user = os.getenv("DB_USER", "postgres")
    db_password = os.getenv("DB_PASSWORD", "password")
    db_port = os.getenv("DB_PORT", "5432")
    
    # Connect to PostgreSQL
    conn = connect_to_postgresql(
        host=db_host,
        database=db_name,
        user=db_user,
        password=db_password,
        port=db_port
    )
    
    if conn:
        # Perform database operations here
        # For example, creating a simple table
        try:
            cursor = conn.cursor()
            
            # Create a sample table
            create_table_query = """
            CREATE TABLE IF NOT EXISTS sample_table (
                id SERIAL PRIMARY KEY,
                name VARCHAR(100),
                created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
            );
            """
            cursor.execute(create_table_query)
            conn.commit()
            print("Sample table created successfully (or already existed).")
            
            # Insert a sample record
            insert_query = """
            INSERT INTO sample_table (name) VALUES (%s) RETURNING id;
            """
            cursor.execute(insert_query, ("Sample Record",))
            record_id = cursor.fetchone()[0]
            conn.commit()
            print(f"Sample record inserted with ID: {record_id}")
            
            # Query the inserted record
            select_query = "SELECT * FROM sample_table WHERE id = %s;"
            cursor.execute(select_query, (record_id,))
            result = cursor.fetchone()
            print(f"Retrieved record: {result}")
            
            cursor.close()
            
        except psycopg2.Error as e:
            print(f"Error performing database operations: {e}")
        finally:
            # Close the connection
            close_connection(conn)
    else:
        print("Failed to establish connection to PostgreSQL.")