#!/usr/bin/env python3
"""
MySQL SELECT Query Script
This script connects to a MySQL database and executes a SELECT query.
"""

import mysql.connector
from mysql.connector import Error
import os
from typing import List, Tuple, Optional


def connect_to_mysql(
    host: str = "localhost", 
    database: str = "test", 
    user: str = "root", 
    password: str = ""
) -> Optional[mysql.connector.MySQLConnection]:
    """
    Establish a connection to the MySQL database.
    
    Args:
        host: MySQL server host
        database: Database name
        user: MySQL username
        password: MySQL password
    
    Returns:
        MySQLConnection object or None if connection fails
    """
    try:
        connection = mysql.connector.connect(
            host=host,
            database=database,
            user=user,
            password=password
        )
        
        if connection.is_connected():
            print(f"Successfully connected to MySQL database: {database}")
            return connection
            
    except Error as e:
        print(f"Error while connecting to MySQL: {e}")
        return None


def execute_select_query(connection: mysql.connector.MySQLConnection, query: str) -> List[Tuple]:
    """
    Execute a SELECT query on the MySQL database.
    
    Args:
        connection: MySQL connection object
        query: SQL SELECT query string
    
    Returns:
        List of tuples containing query results
    """
    try:
        cursor = connection.cursor()
        cursor.execute(query)
        
        # Fetch all results
        records = cursor.fetchall()
        
        # Get column names
        column_names = [desc[0] for desc in cursor.description]
        
        print(f"Query executed successfully: {query}")
        print(f"Number of records returned: {len(records)}")
        print(f"Columns: {column_names}")
        
        return records
        
    except Error as e:
        print(f"Error executing query: {e}")
        return []
    
    finally:
        if cursor:
            cursor.close()


def print_results(results: List[Tuple], limit: int = 10) -> None:
    """
    Print the query results in a formatted way.
    
    Args:
        results: List of tuples containing query results
        limit: Maximum number of results to print
    """
    if not results:
        print("No results to display.")
        return
    
    print("\nQuery Results:")
    print("-" * 50)
    
    # Print up to 'limit' results
    for i, row in enumerate(results[:limit]):
        print(f"Row {i+1}: {row}")
    
    if len(results) > limit:
        print(f"... and {len(results) - limit} more rows")


def main():
    """Main function to demonstrate MySQL SELECT query execution."""
    # Default connection parameters (can be changed or read from environment variables)
    host = os.getenv("MYSQL_HOST", "localhost")
    database = os.getenv("MYSQL_DATABASE", "test")
    user = os.getenv("MYSQL_USER", "root")
    password = os.getenv("MYSQL_PASSWORD", "")
    
    # Create connection
    connection = connect_to_mysql(host, database, user, password)
    
    if connection:
        try:
            # Example SELECT query - this can be modified as needed
            select_query = "SELECT * FROM information_schema.tables LIMIT 5;"
            
            # Execute the query
            results = execute_select_query(connection, select_query)
            
            # Print the results
            print_results(results)
            
        except Exception as e:
            print(f"An error occurred: {e}")
            
        finally:
            # Close the connection
            if connection.is_connected():
                connection.close()
                print("\nMySQL connection closed.")


if __name__ == "__main__":
    main()