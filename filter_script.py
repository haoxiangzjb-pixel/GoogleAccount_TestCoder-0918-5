import pandas as pd
import random
import string
import os

# Create a sample DataFrame
data = {
    'Name': ['Alice', 'Bob', 'Charlie', 'David', 'Eva', 'Frank', 'Grace', 'Henry'],
    'Age': [25, 30, 35, 28, 22, 40, 33, 29],
    'City': ['New York', 'London', 'Paris', 'Tokyo', 'Sydney', 'Berlin', 'Rome', 'Madrid'],
    'Salary': [50000, 60000, 70000, 55000, 45000, 80000, 65000, 58000]
}

df = pd.DataFrame(data)

# Filter the DataFrame: People with age > 28 and salary > 55000
filtered_df = df[(df['Age'] > 28) & (df['Salary'] > 55000)]

print("Original DataFrame:")
print(df)
print("\nFiltered DataFrame (Age > 28 and Salary > 55000):")
print(filtered_df)

# Generate a random filename
def generate_random_filename():
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

# Create the content for the new file
file_content = f'''# Generated DataFrame file
import pandas as pd

# Data
data = {filtered_df.to_dict('records')}

# DataFrame
df = pd.DataFrame(data)

print("Filtered DataFrame:")
print(df)
'''

# Generate random filename and save
random_filename = generate_random_filename()
with open(random_filename, 'w') as f:
    f.write(file_content)

print(f"\nFiltered DataFrame saved to: {random_filename}")