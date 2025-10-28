import tensorflow as tf
import numpy as np

# Set random seed for reproducibility
np.random.seed(42)
tf.random.set_seed(42)

# Generate random data for linear regression
X = np.random.randn(100, 1).astype(np.float32)
true_weight = 2.5
true_bias = 1.0
y = true_weight * X + true_bias + 0.1 * np.random.randn(100, 1).astype(np.float32)

# Create the model
model = tf.keras.Sequential([
    tf.keras.layers.Dense(1, input_shape=(1,))
])

# Compile the model
model.compile(
    optimizer='adam',
    loss='mean_squared_error',
    metrics=['mae']
)

# Train the model
print("Training the model...")
history = model.fit(X, y, epochs=50, verbose=1)

# Print final loss
print(f"Final loss: {history.history['loss'][-1]:.4f}")

# Make a prediction
sample_prediction = model.predict(X[:5])
print(f"Sample predictions: {sample_prediction.flatten()}")
print(f"Actual values: {y[:5].flatten()}")

print("Linear regression model training completed successfully!")
