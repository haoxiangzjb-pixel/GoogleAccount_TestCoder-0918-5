# R script to load a CSV file and print summary statistics

# Load required library (though base R can handle CSV files)
# You can specify your CSV file path here
csv_file <- "data.csv"  # Change this to your CSV file path

# Load the CSV file into a data frame
data <- read.csv(csv_file, header = TRUE)

# Print basic information about the dataset
cat("Dataset dimensions:", dim(data), "\n")
cat("Column names:", names(data), "\n\n")

# Print summary statistics
cat("Summary statistics:\n")
print(summary(data))

# Print structure of the dataset
cat("\nDataset structure:\n")
str(data)

# Print first few rows
cat("\nFirst 6 rows:\n")
print(head(data))