import pandas as pd
import random
import string

# Create a sample DataFrame
data = {
    'Name': ['Alice', 'Bob', 'Charlie', 'David', 'Eve', 'Frank'],
    'Age': [25, 30, 35, 28, 32, 27],
    'City': ['New York', 'London', 'Paris', 'Tokyo', 'Sydney', 'Berlin'],
    'Salary': [50000, 60000, 70000, 55000, 65000, 58000]
}

df = pd.DataFrame(data)

# Filter the DataFrame (for example, people older than 28)
filtered_df = df[df['Age'] > 28]

print("Original DataFrame:")
print(df)
print("\nFiltered DataFrame (Age > 28):")
print(filtered_df)

# Save the filtered DataFrame to a CSV file
filtered_df.to_csv('filtered_data.csv', index=False)
print("\nFiltered DataFrame saved to 'filtered_data.csv'")

# Generate a random filename
random_filename = 'script_' + ''.join(random.choices(string.ascii_lowercase + string.digits, k=8)) + '.py'

# Write this script to the randomly named file
with open(random_filename, 'w') as f:
    f.write('''import pandas as pd
import random
import string

# Create a sample DataFrame
data = {
    'Name': ['Alice', 'Bob', 'Charlie', 'David', 'Eve', 'Frank'],
    'Age': [25, 30, 35, 28, 32, 27],
    'City': ['New York', 'London', 'Paris', 'Tokyo', 'Sydney', 'Berlin'],
    'Salary': [50000, 60000, 70000, 55000, 65000, 58000]
}

df = pd.DataFrame(data)

# Filter the DataFrame (for example, people older than 28)
filtered_df = df[df['Age'] > 28]

print("Original DataFrame:")
print(df)
print("\\nFiltered DataFrame (Age > 28):")
print(filtered_df)

# Save the filtered DataFrame to a CSV file
filtered_df.to_csv('filtered_data.csv', index=False)
print("\\nFiltered DataFrame saved to 'filtered_data.csv'")

# Generate a random filename
random_filename = 'script_' + ''.join(random.choices(string.ascii_lowercase + string.digits, k=8)) + '.py'
print(f"\\nScript saved to: {random_filename}")
''')

print(f"\\nScript saved to: {random_filename}")