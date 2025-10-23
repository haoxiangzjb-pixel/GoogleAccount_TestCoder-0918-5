import tensorflow as tf
import numpy as np
import matplotlib.pyplot as plt

# Generate sample data for linear regression
np.random.seed(42)
X = np.random.randn(100, 1).astype(np.float32)
y = 2 * X + 1 + 0.1 * np.random.randn(100, 1).astype(np.float32)

# Build the model
model = tf.keras.Sequential([
    tf.keras.layers.Dense(1, input_shape=(1,))
])

# Compile the model
model.compile(optimizer='adam',
              loss='mean_squared_error',
              metrics=['mae'])

# Print model summary
print("Model Summary:")
model.summary()

# Train the model
print("\nTraining the model...")
history = model.fit(X, y, epochs=100, verbose=0)

# Evaluate the model
loss, mae = model.evaluate(X, y, verbose=0)
print(f"\nModel Evaluation - Loss: {loss:.4f}, MAE: {mae:.4f}")

# Make predictions
predictions = model.predict(X[:5])
print(f"\nFirst 5 predictions: {predictions.flatten()}")
print(f"Actual values: {y[:5].flatten()}")

# Get the learned parameters
weights, bias = model.layers[0].get_weights()
print(f"\nLearned parameters - Weight: {weights[0][0]:.4f}, Bias: {bias[0]:.4f}")
print(f"True parameters - Weight: 2.0, Bias: 1.0")

# Plot training history
plt.figure(figsize=(12, 4))

plt.subplot(1, 2, 1)
plt.plot(history.history['loss'])
plt.title('Model Loss')
plt.xlabel('Epoch')
plt.ylabel('Loss')

plt.subplot(1, 2, 2)
plt.scatter(X, y, alpha=0.5, label='Data')
plt.plot(X, model.predict(X), color='red', label='Fitted line')
plt.title('Linear Regression Fit')
plt.legend()

plt.tight_layout()
plt.show()

print("\nLinear regression model successfully built and trained!")