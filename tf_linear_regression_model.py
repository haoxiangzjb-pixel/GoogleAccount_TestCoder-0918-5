import tensorflow as tf
import numpy as np
import random
import os

# Set random seed for reproducibility
random_seed = random.randint(1, 10000)
tf.random.set_seed(random_seed)
np.random.seed(random_seed)
random.seed(random_seed)

# Generate synthetic data for linear regression
num_samples = 1000
X = np.random.randn(num_samples, 1).astype(np.float32)
true_weight = 2.5
true_bias = 0.5
y = true_weight * X + true_bias + 0.1 * np.random.randn(num_samples, 1).astype(np.float32)

# Split data into training and testing sets
train_size = int(0.8 * num_samples)
X_train, X_test = X[:train_size], X[train_size:]
y_train, y_test = y[:train_size], y[train_size:]

# Build the model
model = tf.keras.Sequential([
    tf.keras.layers.Dense(1, input_shape=(1,))
])

# Compile the model
model.compile(
    optimizer='adam',
    loss='mean_squared_error',
    metrics=['mae']
)

# Print model summary
print("Model Summary:")
model.summary()

# Train the model
print("\nTraining the model...")
history = model.fit(
    X_train, y_train,
    epochs=100,
    batch_size=32,
    validation_split=0.2,
    verbose=1
)

# Evaluate the model
print("\nEvaluating the model...")
test_loss, test_mae = model.evaluate(X_test, y_test, verbose=0)
print(f"Test Loss (MSE): {test_loss}")
print(f"Test MAE: {test_mae}")

# Make predictions
print("\nMaking predictions...")
predictions = model.predict(X_test[:5])
print("First 5 predictions:", predictions.flatten())
print("Actual values:", y_test[:5].flatten())

# Print learned parameters
learned_weight, learned_bias = model.layers[0].get_weights()
print(f"\nLearned weight: {learned_weight[0][0]:.3f} (true: {true_weight})")
print(f"Learned bias: {learned_bias[0]:.3f} (true: {true_bias})")

# Save the trained model
model_save_path = f"linear_regression_model_{random_seed}"
model.save(model_save_path)
print(f"\nModel saved to {model_save_path}")