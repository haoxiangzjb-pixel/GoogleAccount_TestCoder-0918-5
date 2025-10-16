import psycopg2

def connect_to_postgres(host, database, user, password, port=5432):
    """
    Connect to PostgreSQL database using psycopg2
    """
    try:
        connection = psycopg2.connect(
            host=host,
            database=database,
            user=user,
            password=password,
            port=port
        )
        print('Successfully connected to PostgreSQL database!')
        return connection
    except psycopg2.Error as e:
        print(f'Error connecting to PostgreSQL: {e}')
        return None

def main():
    # Replace these with your actual database credentials
    HOST = 'localhost'  # or your database host
    DATABASE = 'your_database_name'
    USER = 'your_username'
    PASSWORD = 'your_password'
    PORT = 5432  # default PostgreSQL port
    
    conn = connect_to_postgres(HOST, DATABASE, USER, PASSWORD, PORT)
    
    if conn:
        cursor = conn.cursor()
        cursor.execute('SELECT version();')
        db_version = cursor.fetchone()
        print(f'PostgreSQL version: {db_version[0]}')
        cursor.close()
        conn.close()
        print('Connection closed.')

if __name__ == '__main__':
    main()
