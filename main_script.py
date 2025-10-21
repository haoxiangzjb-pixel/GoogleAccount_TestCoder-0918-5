import pandas as pd
import random
import string
import os

def create_and_filter_dataframe():
    # Create a sample DataFrame
    data = {
        'Name': ['Alice', 'Bob', 'Charlie', 'David', 'Eve', 'Frank', 'Grace', 'Henry'],
        'Age': [25, 30, 35, 28, 32, 27, 31, 29],
        'City': ['New York', 'London', 'Paris', 'Tokyo', 'Sydney', 'Berlin', 'Rome', 'Madrid'],
        'Salary': [50000, 60000, 70000, 55000, 65000, 58000, 62000, 57000]
    }

    df = pd.DataFrame(data)
    print("Original DataFrame:")
    print(df)
    
    # Filter the DataFrame (for example, people older than 28)
    filtered_df = df[df['Age'] > 28]
    
    print("\nFiltered DataFrame (Age > 28):")
    print(filtered_df)

    # Generate a random filename for the Python script
    random_script_name = 'filtered_script_' + ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.py'
    
    # Create content for the new script that will contain the filtered data
    script_content = f'''import pandas as pd

# Filtered DataFrame
filtered_data = {filtered_df.to_dict('records')}

# Convert back to DataFrame
df_filtered = pd.DataFrame(filtered_data)

print("Filtered DataFrame loaded from script:")
print(df_filtered)

# You can perform additional operations on the filtered data here
'''
    
    # Write the script to the randomly named file
    with open(random_script_name, 'w') as f:
        f.write(script_content)
    
    print(f"\nFiltered DataFrame saved to script: {random_script_name}")
    
    # Also save to CSV as an example of saving filtered data
    csv_filename = 'filtered_data.csv'
    filtered_df.to_csv(csv_filename, index=False)
    print(f"Filtered DataFrame also saved to: {csv_filename}")
    
    return random_script_name

if __name__ == "__main__":
    # Make sure pandas is available
    try:
        import pandas as pd
        script_name = create_and_filter_dataframe()
    except ImportError:
        print("Pandas is not installed. Please install it using 'pip install pandas'")