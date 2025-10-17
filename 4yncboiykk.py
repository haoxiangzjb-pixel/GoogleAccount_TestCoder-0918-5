# Filtered DataFrame
import pandas as pd

# Data filtered where Age > 25
filtered_data = [{'Name': 'Bob', 'Age': 32, 'City': 'London', 'Salary': 65000}, {'Name': 'David', 'Age': 47, 'City': 'Tokyo', 'Salary': 80000}, {'Name': 'Frank', 'Age': 38, 'City': 'Berlin', 'Salary': 70000}, {'Name': 'Grace', 'Age': 30, 'City': 'Rome', 'Salary': 55000}, {'Name': 'Henry', 'Age': 26, 'City': 'Madrid', 'Salary': 60000}]

# Convert back to DataFrame if needed
df_filtered = pd.DataFrame(filtered_data)
print(df_filtered)
