import pandas as pd
import random
import string

def create_sample_dataframe():
    """Create a sample DataFrame for demonstration."""
    data = {
        'name': ['Alice', 'Bob', 'Charlie', 'Diana', 'Eve', 'Frank', 'Grace', 'Henry'],
        'age': [25, 30, 35, 28, 32, 27, 45, 38],
        'city': ['New York', 'London', 'Paris', 'New York', 'Tokyo', 'London', 'Sydney', 'Berlin'],
        'salary': [50000, 60000, 70000, 55000, 65000, 58000, 80000, 75000],
        'department': ['Engineering', 'Marketing', 'Engineering', 'HR', 'Sales', 'Marketing', 'Engineering', 'Sales']
    }
    return pd.DataFrame(data)

def filter_dataframe(df):
    """Filter the DataFrame based on some criteria."""
    # Example: Filter for employees in Engineering department with salary > 60000
    filtered_df = df[(df['department'] == 'Engineering') & (df['salary'] > 60000)]
    return filtered_df

def generate_random_filename():
    """Generate a random filename with .py extension."""
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f'filtered_data_{random_string}.py'

def save_filtered_data_to_file(filtered_df, filename):
    """Save the filtered DataFrame to a Python file with random name."""
    with open(filename, 'w') as f:
        f.write("# Filtered DataFrame saved to this file\n")
        f.write("import pandas as pd\n\n")
        # Convert DataFrame to a format that can be reconstructed in Python
        f.write("data = " + str(filtered_df.to_dict('records')) + "\n")
        f.write("filtered_data = pd.DataFrame(data)\n")
        f.write("print('Filtered data:')\n")
        f.write("print(filtered_data)\n")

def main():
    # Create the sample DataFrame
    df = create_sample_dataframe()
    
    print("Original DataFrame:")
    print(df)
    print("\n" + "="*50 + "\n")
    
    # Filter the DataFrame
    filtered_df = filter_dataframe(df)
    
    print("Filtered DataFrame (Engineering department with salary > 60000):")
    print(filtered_df)
    print("\n" + "="*50 + "\n")
    
    # Generate a random filename
    random_filename = generate_random_filename()
    
    # Save the filtered DataFrame to the randomly named file
    save_filtered_data_to_file(filtered_df, random_filename)
    
    print(f"Filtered DataFrame saved to {random_filename}")

if __name__ == "__main__":
    main()