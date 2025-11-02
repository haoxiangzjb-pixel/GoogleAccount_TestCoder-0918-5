import tensorflow as tf
import numpy as np
import matplotlib.pyplot as plt

# Set random seed for reproducibility
tf.random.set_seed(42)
np.random.seed(42)

# Generate synthetic data for linear regression: y = 3x + 2 + noise
num_samples = 1000
X = np.random.randn(num_samples, 1).astype(np.float32)
y = 3 * X + 2 + np.random.normal(0, 0.5, (num_samples, 1)).astype(np.float32)

# Split data into training and testing sets
split_idx = int(0.8 * num_samples)
X_train, X_test = X[:split_idx], X[split_idx:]
y_train, y_test = y[:split_idx], y[split_idx:]

# Build the linear regression model using Keras
model = tf.keras.Sequential([
    tf.keras.layers.Dense(units=1, input_shape=(1,), name='linear_layer')
])

# Compile the model with optimizer, loss function, and metrics
model.compile(
    optimizer=tf.keras.optimizers.SGD(learning_rate=0.01),
    loss='mean_squared_error',
    metrics=['mae']
)

# Display model summary
print("Model Architecture:")
model.summary()

# Train the model
print("\nTraining the model...")
history = model.fit(
    X_train, y_train,
    epochs=100,
    batch_size=32,
    validation_data=(X_test, y_test),
    verbose=1
)

# Evaluate the model
print("\nEvaluating the model...")
test_loss, test_mae = model.evaluate(X_test, y_test, verbose=0)
print(f"Test Loss (MSE): {test_loss:.4f}")
print(f"Test MAE: {test_mae:.4f}")

# Get the learned parameters
weights, bias = model.layers[0].get_weights()
print(f"\nLearned parameters:")
print(f"Weight: {weights[0][0]:.4f}")
print(f"Bias: {bias[0]:.4f}")
print(f"True parameters: Weight=3.0000, Bias=2.0000")

# Make predictions
predictions = model.predict(X_test)

# Optional: Plot results
plt.figure(figsize=(10, 6))
plt.scatter(X_test, y_test, alpha=0.5, label='True values')
plt.scatter(X_test, predictions, alpha=0.5, label='Predictions')
plt.xlabel('X')
plt.ylabel('y')
plt.title('Linear Regression: True vs Predicted Values')
plt.legend()
plt.grid(True)
plt.show()

print("\nLinear regression model built and trained successfully!")