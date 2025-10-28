import matplotlib.pyplot as plt
import numpy as np
import random
import string

# Generate random data
np.random.seed(42)  # for reproducible results
x = np.random.randn(100)
y = np.random.randn(100)

# Create a random filename
random_name = "scatter_plot_" + ''.join(random.choices(string.digits, k=4)) + ".png"

# Create the scatter plot
plt.figure(figsize=(8, 6))
plt.scatter(x, y)
plt.title('Scatter Plot')
plt.xlabel('X values')
plt.ylabel('Y values')
plt.grid(True)

# Save the plot with the random filename
plt.savefig(random_name)
plt.close()

print(f"Scatter plot saved as: {random_name}")