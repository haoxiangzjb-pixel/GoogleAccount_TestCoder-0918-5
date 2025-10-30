import pandas as pd
import random
import string
import os

def generate_random_filename(extension='.py'):
    """Generate a random filename with the specified extension."""
    random_name = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    return random_name + extension

def create_filtered_dataframe_script():
    """Create a script that filters a DataFrame and save it to a randomly named .py file."""
    # Create sample data
    data = {
        'Name': ['Alice', 'Bob', 'Charlie', 'David', 'Eve'],
        'Age': [25, 30, 35, 28, 32],
        'City': ['New York', 'London', 'Paris', 'Tokyo', 'Sydney'],
        'Salary': [50000, 60000, 70000, 55000, 65000]
    }
    
    df = pd.DataFrame(data)
    
    # Filter the DataFrame (e.g., people older than 29)
    filtered_df = df[df['Age'] > 29]
    
    # Generate a random filename
    random_filename = generate_random_filename()
    
    # Create the content for the new .py file
    script_content = f'''import pandas as pd

# Generated DataFrame filtering script
data = {{
    'Name': ['Alice', 'Bob', 'Charlie', 'David', 'Eve'],
    'Age': [25, 30, 35, 28, 32],
    'City': ['New York', 'London', 'Paris', 'Tokyo', 'Sydney'],
    'Salary': [50000, 60000, 70000, 55000, 65000]
}}

df = pd.DataFrame(data)
print("Original DataFrame:")
print(df)
print()

# Filter the DataFrame (people older than 29)
filtered_df = df[df['Age'] > 29]
print("Filtered DataFrame (Age > 29):")
print(filtered_df)
'''
    
    # Write the content to the randomly named file
    with open(random_filename, 'w') as file:
        file.write(script_content)
    
    print(f"Created filtered DataFrame script: {random_filename}")
    print("Original DataFrame:")
    print(df)
    print()
    print("Filtered DataFrame (Age > 29):")
    print(filtered_df)
    
    return random_filename

if __name__ == "__main__":
    created_file = create_filtered_dataframe_script()
    print(f"\nThe script has been saved to: {created_file}")