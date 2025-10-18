# Filtered DataFrame saved to this file
import pandas as pd

data = [{'name': 'Charlie', 'age': 35, 'city': 'Paris', 'salary': 70000, 'department': 'Engineering'}, {'name': 'Grace', 'age': 45, 'city': 'Sydney', 'salary': 80000, 'department': 'Engineering'}]
filtered_data = pd.DataFrame(data)
print('Filtered data:')
print(filtered_data)
