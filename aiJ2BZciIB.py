import pandas as pd

# Generated DataFrame filtering script
data = {
    'Name': ['Alice', 'Bob', 'Charlie', 'David', 'Eve'],
    'Age': [25, 30, 35, 28, 32],
    'City': ['New York', 'London', 'Paris', 'Tokyo', 'Sydney'],
    'Salary': [50000, 60000, 70000, 55000, 65000]
}

df = pd.DataFrame(data)
print("Original DataFrame:")
print(df)
print()

# Filter the DataFrame (people older than 29)
filtered_df = df[df['Age'] > 29]
print("Filtered DataFrame (Age > 29):")
print(filtered_df)
