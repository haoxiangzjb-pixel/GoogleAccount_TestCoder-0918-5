import pandas as pd
import random
import string

# Create a sample DataFrame
data = {
    'Name': ['Alice', 'Bob', 'Charlie', 'David', 'Eva', 'Frank', 'Grace', 'Henry'],
    'Age': [25, 32, 18, 47, 22, 38, 30, 27],
    'City': ['New York', 'London', 'Paris', 'Tokyo', 'Sydney', 'Berlin', 'Rome', 'Madrid'],
    'Salary': [50000, 65000, 40000, 80000, 45000, 70000, 55000, 60000]
}
df = pd.DataFrame(data)

# Filter the DataFrame (for example, people older than 25)
filtered_df = df[df['Age'] > 25]

print("Original DataFrame:")
print(df)
print("\nFiltered DataFrame (Age > 25):")
print(filtered_df)

# Generate a random filename
random_filename = 'filtered_data_' + ''.join(random.choices(string.ascii_lowercase + string.digits, k=8)) + '.py'

# Save the filtered DataFrame to the randomly named Python file
with open(random_filename, 'w') as f:
    f.write("# Filtered DataFrame saved to this file\n\n")
    f.write("import pandas as pd\n\n")
    f.write("data_dict = ")
    f.write(str(filtered_df.to_dict('records')))
    f.write("\n\nfiltered_data = pd.DataFrame(data_dict)\n")
    f.write("\nprint('Filtered data loaded successfully!')\n")
    f.write("print(filtered_data)\n")

print(f"\nFiltered DataFrame saved to {random_filename}")