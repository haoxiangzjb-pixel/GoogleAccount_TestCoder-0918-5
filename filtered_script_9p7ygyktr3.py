import pandas as pd

# Filtered DataFrame
filtered_data = [{'Name': 'Bob', 'Age': 30, 'City': 'London', 'Salary': 60000}, {'Name': 'Charlie', 'Age': 35, 'City': 'Paris', 'Salary': 70000}, {'Name': 'Eve', 'Age': 32, 'City': 'Sydney', 'Salary': 65000}, {'Name': 'Grace', 'Age': 31, 'City': 'Rome', 'Salary': 62000}, {'Name': 'Henry', 'Age': 29, 'City': 'Madrid', 'Salary': 57000}]

# Convert back to DataFrame
df_filtered = pd.DataFrame(filtered_data)

print("Filtered DataFrame loaded from script:")
print(df_filtered)

# You can perform additional operations on the filtered data here
