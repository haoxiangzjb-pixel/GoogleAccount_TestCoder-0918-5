import pandas as pd
import random
import string
import os

def generate_random_filename(extension='.py'):
    """Generate a random filename with the specified extension."""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}{extension}"

def filter_dataframe():
    # Create a sample DataFrame
    data = {
        'Name': ['Alice', 'Bob', 'Charlie', 'David', 'Eve', 'Frank'],
        'Age': [25, 30, 35, 28, 32, 27],
        'City': ['New York', 'London', 'Paris', 'Tokyo', 'Sydney', 'Berlin'],
        'Salary': [50000, 60000, 70000, 55000, 65000, 58000]
    }
    
    df = pd.DataFrame(data)
    print("Original DataFrame:")
    print(df)
    print()
    
    # Filter the DataFrame (for example, people older than 28)
    filtered_df = df[df['Age'] > 28]
    print("Filtered DataFrame (Age > 28):")
    print(filtered_df)
    print()
    
    # Generate a random filename
    random_filename = generate_random_filename()
    
    # Save the filtered DataFrame to the randomly named Python file
    with open(random_filename, 'w') as file:
        file.write("# Filtered DataFrame saved to this file\n")
        file.write("import pandas as pd\n\n")
        file.write("# Data for the filtered DataFrame:\n")
        file.write(f"filtered_data = {filtered_df.to_dict('records')}\n\n")
        file.write("# Convert to DataFrame\n")
        file.write("df = pd.DataFrame(filtered_data)\n")
        file.write("print('Filtered DataFrame:')\n")
        file.write("print(df)\n")
    
    print(f"Filtered DataFrame saved to: {random_filename}")
    return random_filename

if __name__ == "__main__":
    filter_dataframe()