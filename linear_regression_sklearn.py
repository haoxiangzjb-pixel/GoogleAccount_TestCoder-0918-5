import numpy as np
from sklearn.linear_model import LinearRegression
from sklearn.metrics import mean_squared_error
import matplotlib.pyplot as plt

# Generate sample data for linear regression
np.random.seed(42)
X = np.random.rand(100, 1).astype(np.float32)
y = 3.5 * X + 2.0 + np.random.randn(100, 1) * 0.1  # y = 3.5x + 2 + noise

# Create and train the linear regression model
model = LinearRegression()
model.fit(X, y)

# Get the learned parameters
slope = model.coef_[0][0]
intercept = model.intercept_[0]

print(f"Learned slope: {slope:.3f}")
print(f"Learned intercept: {intercept:.3f}")

# Make predictions
predictions = model.predict(X)

# Calculate final loss
mse = mean_squared_error(y, predictions)
print(f"\nMean Squared Error: {mse:.6f}")

# Plot the results
plt.figure(figsize=(10, 6))
plt.scatter(X, y, label='Data', alpha=0.6)
plt.plot(X, predictions, color='red', label='Fitted line')
plt.xlabel('X')
plt.ylabel('y')
plt.title('Linear Regression with Scikit-learn')
plt.legend()
plt.show()

print("\nModel training completed successfully!")