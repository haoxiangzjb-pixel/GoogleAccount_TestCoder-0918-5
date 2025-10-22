# Load a CSV file and print summary statistics
# Usage: Rscript load_and_summary.R <csv_file_path>

# Check if a command line argument is provided
if (length(commandArgs(trailingOnly = TRUE)) < 1) {
  stop("Please provide a CSV file path as an argument")
}

# Get the CSV file path from command line arguments
csv_file <- commandArgs(trailingOnly = TRUE)[1]

# Load the CSV file
data <- read.csv(csv_file)

# Print summary statistics
print(summary(data))