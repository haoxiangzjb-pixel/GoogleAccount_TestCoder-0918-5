# Load CSV file and print summary statistics
# Read the CSV file (assuming it's in the current directory)
data <- read.csv("data.csv")

# Print the structure of the data
print("Data Structure:")
str(data)

# Print summary statistics
print("Summary Statistics:")
summary(data)

# Print the first few rows
print("First 6 rows:")
head(data)