# Filtered DataFrame saved to this file

import pandas as pd

filtered_data =       Name  Age    City  Salary
# 1      Bob   30  London   60000
# 2  Charlie   35   Paris   70000
# 4      Eve   32  Sydney   65000

# Actual DataFrame representation
data = {
    'Name': ['Bob', 'Charlie', 'Eve'],
    'Age': [30, 35, 32],
    'City': ['London', 'Paris', 'Sydney'],
    'Salary': [60000, 70000, 65000],
}
filtered_df = pd.DataFrame(data)
print('Filtered DataFrame:')
print(filtered_df)
