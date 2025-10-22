import pandas as pd
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def create_and_filter_dataframe():
    """Create a sample DataFrame and filter it"""
    # Create a sample DataFrame
    data = {
        'Name': ['Alice', 'Bob', 'Charlie', 'Diana', 'Eve', 'Frank'],
        'Age': [25, 30, 35, 28, 32, 27],
        'City': ['New York', 'London', 'Paris', 'Tokyo', 'Sydney', 'Berlin'],
        'Salary': [50000, 60000, 70000, 55000, 65000, 58000]
    }
    
    df = pd.DataFrame(data)
    print("Original DataFrame:")
    print(df)
    print("\n")
    
    # Filter the DataFrame (e.g., people older than 29)
    filtered_df = df[df['Age'] > 29]
    print("Filtered DataFrame (Age > 29):")
    print(filtered_df)
    print("\n")
    
    return filtered_df

def save_filtered_data_to_random_file():
    """Create filtered DataFrame and save it to a randomly named .py file"""
    filtered_df = create_and_filter_dataframe()
    
    # Generate random filename
    random_filename = generate_random_filename()
    print(f"Saving filtered DataFrame to: {random_filename}")
    
    # Create the content for the new file
    file_content = f'''# This file was generated with a filtered DataFrame
import pandas as pd

# Filtered DataFrame (Age > 29)
data = {filtered_df.to_dict('records')}

df = pd.DataFrame(data)
print("Filtered DataFrame loaded from {random_filename}:")
print(df)
'''
    
    # Write the content to the randomly named file
    with open(random_filename, 'w') as file:
        file.write(file_content)
    
    print(f"Successfully saved filtered DataFrame to {random_filename}")

if __name__ == "__main__":
    save_filtered_data_to_random_file()