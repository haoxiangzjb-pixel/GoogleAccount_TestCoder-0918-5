# DataFrame Filter Script

This project contains a Python script that demonstrates filtering a DataFrame using Pandas and saving the result to a randomly named .py file.

## Files

- `filter_script.py`: Main script that creates a sample DataFrame, filters it, and saves the result to a randomly named .py file
- `filtered_data_*.py`: Generated files containing filtered DataFrame data (filename varies due to random naming)

## How it works

1. A sample DataFrame is created with columns: Name, Age, City, and Salary
2. The DataFrame is filtered to include only rows where Age > 28
3. A random filename is generated in the format `filtered_data_xxxxxxxx.py`
4. The filtered DataFrame is saved to the randomly named .py file