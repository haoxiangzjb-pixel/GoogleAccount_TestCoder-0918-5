import pandas as pd
import random
import string

# Create a sample DataFrame
data = {
    'Name': ['Alice', 'Bob', 'Charlie', 'David', 'Eva', 'Frank', 'Grace', 'Henry'],
    'Age': [25, 32, 18, 47, 22, 38, 30, 26],
    'City': ['New York', 'London', 'Paris', 'Tokyo', 'Sydney', 'Berlin', 'Rome', 'Madrid'],
    'Salary': [50000, 65000, 30000, 80000, 45000, 70000, 55000, 60000]
}

df = pd.DataFrame(data)

# Filter the DataFrame (for example, people older than 25)
filtered_df = df[df['Age'] > 25]

# Generate a random filename
random_filename = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.py'

# Save the filtered DataFrame to the randomly named .py file
with open(random_filename, 'w') as f:
    f.write('# Filtered DataFrame\n')
    f.write('import pandas as pd\n\n')
    f.write('# Data filtered where Age > 25\n')
    f.write(f'filtered_data = {filtered_df.to_dict(orient="records")}\n\n')
    f.write('# Convert back to DataFrame if needed\n')
    f.write('df_filtered = pd.DataFrame(filtered_data)\n')
    f.write('print(df_filtered)\n')

print(f"Filtered DataFrame saved to {random_filename}")
print("Filtered data:")
print(filtered_df)