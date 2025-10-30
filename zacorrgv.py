import pandas as pd

# This script was randomly generated
# Filtered DataFrame saved with condition: Age > 25

data = {
    'Name': ['Bob', 'Charlie', 'David'],
    'Age': [30, 35, 28],
    'City': ['London', 'Paris', 'Tokyo'],
    'Salary': [60000, 70000, 55000]
}

df = pd.DataFrame(data)
print("Filtered DataFrame:")
print(df)
print()
print("Shape of filtered DataFrame:", df.shape)
