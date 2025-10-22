# R script to load CSV file and print summary statistics

# Load the CSV file
# Note: Replace 'data.csv' with the path to your actual CSV file
data <- read.csv("data.csv")

# Print the structure of the data
print("Data Structure:")
str(data)

# Print summary statistics
print("Summary Statistics:")
summary(data)

# Print first few rows
print("First 6 rows:")
head(data)

# Print dimensions of the data
print(paste("Data Dimensions:", nrow(data), "rows and", ncol(data), "columns"))

# Print column names
print("Column Names:")
print(colnames(data))