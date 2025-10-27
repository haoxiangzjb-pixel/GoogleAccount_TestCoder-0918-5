# MySQL Query Script

This repository contains a Python script that connects to a MySQL database and executes a SELECT query.

## File Description

- `mysql_query_script_739284.py`: Python script that connects to MySQL and executes a SELECT query

## Usage

To run the script:

```bash
pip install mysql-connector-python
python mysql_query_script_739284.py
```

## Configuration

The script uses environment variables for database connection:
- `DB_HOST`: MySQL host (defaults to 'localhost')
- `DB_NAME`: Database name (defaults to 'your_database_name')
- `DB_USER`: Username (defaults to 'your_username')
- `DB_PASSWORD`: Password (defaults to 'your_password')

You can set these environment variables before running the script:

```bash
export DB_HOST=localhost
export DB_NAME=your_database
export DB_USER=your_username
export DB_PASSWORD=your_password
python mysql_query_script_739284.py
```