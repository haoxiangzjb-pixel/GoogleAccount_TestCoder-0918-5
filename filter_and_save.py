import pandas as pd
import random
import string
import os

def generate_random_filename(extension=".py"):
    """Generate a random filename with the specified extension."""
    letters = string.ascii_lowercase + string.digits
    random_name = ''.join(random.choice(letters) for i in range(10))
    return f"{random_name}{extension}"

def main():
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
    
    # Filter the DataFrame: select people older than 28
    filtered_df = df[df['Age'] > 28]
    print("\nFiltered DataFrame (Age > 28):")
    print(filtered_df)
    
    # Generate a random filename
    random_filename = generate_random_filename()
    print(f"\nSaving filtered DataFrame to: {random_filename}")
    
    # Save the filtered DataFrame to the randomly named .py file
    with open(random_filename, 'w') as file:
        file.write("# Filtered DataFrame saved to this file\n\n")
        file.write("import pandas as pd\n\n")
        file.write("# Data for the filtered DataFrame\n")
        file.write(f"filtered_data = {filtered_df.to_dict(orient='records')}\n\n")
        file.write("# Create the DataFrame\n")
        file.write("df = pd.DataFrame(filtered_data)\n\n")
        file.write("print('Filtered DataFrame:')\n")
        file.write("print(df)\n")
    
    print(f"Successfully saved filtered DataFrame to {random_filename}")

if __name__ == "__main__":
    main()