import tensorflow as tf
import numpy as np

# Generate smaller sample data for linear regression to make training faster
np.random.seed(42)
X = np.random.randn(50, 1).astype(np.float32)
y = 2 * X + 1 + 0.1 * np.random.randn(50, 1).astype(np.float32)

# Create a simple linear regression model
model = tf.keras.Sequential([
    tf.keras.layers.Dense(1, input_shape=(1,))
])

# Compile the model
model.compile(optimizer='sgd',  # Using SGD for faster convergence on simple problem
              loss='mean_squared_error',
              metrics=['mae'])

# Display model summary
print("Model Summary:")
model.summary()

# Train the model for fewer epochs
print("\nTraining the model...")
history = model.fit(X, y, epochs=10, verbose=1)

# Get the learned parameters
weights, bias = model.layers[0].get_weights()
print(f"\nLearned weight: {weights[0][0]:.4f}")
print(f"Learned bias: {bias[0]:.4f}")

# Make predictions
predictions = model.predict(X)

# Print some sample predictions vs actual values
print("\nSample predictions vs actual values:")
for i in range(min(5, len(X))):
    print(f"X: {X[i][0]:.4f}, Predicted: {predictions[i][0]:.4f}, Actual: {y[i][0]:.4f}")

print("\nModel training completed successfully!")