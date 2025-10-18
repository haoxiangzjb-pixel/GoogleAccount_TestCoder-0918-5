# Filtered DataFrame saved to this file
import pandas as pd

data = [{'name': 'Bob', 'age': 30, 'city': 'London', 'salary': 60000}, {'name': 'Charlie', 'age': 35, 'city': 'Paris', 'salary': 70000}, {'name': 'Eve', 'age': 32, 'city': 'Tokyo', 'salary': 65000}]
filtered_data = pd.DataFrame(data)
print('Filtered data:')
print(filtered_data)
