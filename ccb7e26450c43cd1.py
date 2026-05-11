import tensorflow as tf
import numpy as np

# Generate synthetic data for linear regression
# y = 2x + 1 + noise
np.random.seed(42)
X_train = np.random.rand(100, 1).astype(np.float32)
y_train = 2 * X_train + 1 + 0.1 * np.random.randn(100, 1).astype(np.float32)

# Define the model (simple linear regression: y = wx + b)
model = tf.keras.Sequential([
    tf.keras.layers.Dense(units=1, input_shape=(1,))
])

# Compile the model with SGD optimizer and MSE loss
model.compile(optimizer=tf.keras.optimizers.SGD(learning_rate=0.1),
              loss='mean_squared_error')

# Train the model
print("Training the linear regression model...")
history = model.fit(X_train, y_train, epochs=100, verbose=0)

# Get the learned weights
weights = model.get_weights()
w = weights[0][0][0]
b = weights[1][0]

print(f"Learned parameters: w = {w:.4f}, b = {b:.4f}")
print(f"Expected parameters: w = 2.0, b = 1.0")

# Make predictions on sample data
X_test = np.array([[0.5], [1.0], [1.5]], dtype=np.float32)
predictions = model.predict(X_test, verbose=0)

print("\nPredictions:")
for x, y_pred in zip(X_test.flatten(), predictions.flatten()):
    print(f"  X = {x:.2f} -> y_pred = {y_pred:.4f}")

print("\nModel training complete!")
