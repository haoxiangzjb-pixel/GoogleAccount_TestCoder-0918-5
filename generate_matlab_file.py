import random
import numpy as np

def calculate_mean(data):
    """Calculate the mean of input data"""
    if len(data) == 0:
        raise ValueError("Input data cannot be empty")
    return sum(data) / len(data)

# Generate a random filename
random_number = random.randint(1000, 9999)
random_filename = f"mean_result_{random_number}.m"

# Example data
data = [1, 2, 3, 4, 5]
mean_value = calculate_mean(data)

# Create MATLAB file with random name containing the mean result
with open(random_filename, 'w') as fid:
    fid.write('% This file contains the mean result\n')
    fid.write(f'mean_result = {mean_value:.6f};\n')
    fid.write('% Calculated from data: ')
    fid.write(' '.join(map(str, data)))
    fid.write('\n')

print(f'Mean value {mean_value:.6f} saved to file {random_filename}')