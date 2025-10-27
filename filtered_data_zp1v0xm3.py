# Filtered DataFrame saved to this file

import pandas as pd

data_dict = [{'Name': 'Bob', 'Age': 32, 'City': 'London', 'Salary': 65000}, {'Name': 'David', 'Age': 47, 'City': 'Tokyo', 'Salary': 80000}, {'Name': 'Frank', 'Age': 38, 'City': 'Berlin', 'Salary': 70000}, {'Name': 'Grace', 'Age': 30, 'City': 'Rome', 'Salary': 55000}, {'Name': 'Henry', 'Age': 27, 'City': 'Madrid', 'Salary': 60000}]

filtered_data = pd.DataFrame(data_dict)

print('Filtered data loaded successfully!')
print(filtered_data)
