import pandas as pd
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension"""
    letters = string.ascii_lowercase
    random_name = ''.join(random.choice(letters) for i in range(8))
    return f"{random_name}.py"

def create_filter_script():
    """Create a Python script that filters a DataFrame and saves it"""
    # Create sample data
    data = {
        'Name': ['Alice', 'Bob', 'Charlie', 'David', 'Eve'],
        'Age': [25, 30, 35, 28, 22],
        'City': ['New York', 'London', 'Paris', 'Tokyo', 'Sydney'],
        'Salary': [50000, 60000, 70000, 55000, 45000]
    }
    
    df = pd.DataFrame(data)
    
    # Filter the DataFrame (e.g., people older than 25)
    filtered_df = df[df['Age'] > 25]
    
    # Generate random filename
    random_filename = generate_random_filename()
    
    # Create the content for the new Python script
    script_content = f'''import pandas as pd

# This script was randomly generated
# Filtered DataFrame saved with condition: Age > 25

data = {{
    'Name': {filtered_df['Name'].tolist()},
    'Age': {filtered_df['Age'].tolist()},
    'City': {filtered_df['City'].tolist()},
    'Salary': {filtered_df['Salary'].tolist()}
}}

df = pd.DataFrame(data)
print("Filtered DataFrame:")
print(df)
print()
print("Shape of filtered DataFrame:", df.shape)
'''
    
    # Write the script to the randomly named file
    with open(random_filename, 'w') as f:
        f.write(script_content)
    
    print(f"Script saved to {random_filename}")
    print("Original DataFrame:")
    print(df)
    print()
    print("Filtered DataFrame (Age > 25):")
    print(filtered_df)
    
    return random_filename

if __name__ == "__main__":
    filename = create_filter_script()