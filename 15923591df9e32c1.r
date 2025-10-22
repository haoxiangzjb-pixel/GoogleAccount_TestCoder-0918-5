# R script to load a CSV file and print summary statistics

# Load the CSV file
# Note: Replace 'your_file.csv' with the actual path to your CSV file
csv_data <- read.csv("your_file.csv")

# Print basic summary statistics
print("Summary Statistics:")
print(summary(csv_data))

# Print additional information about the dataset
print("Dataset Structure:")
str(csv_data)

print("First few rows:")
head(csv_data)

print("Dimensions of the dataset:")
dim(csv_data)