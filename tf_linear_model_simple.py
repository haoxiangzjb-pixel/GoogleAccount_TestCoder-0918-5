import tensorflow as tf
import numpy as np

print("TensorFlow version:", tf.__version__)

# Generate a smaller dataset for linear regression
np.random.seed(42)
X = np.random.rand(50, 1).astype(np.float32)
y = 3.5 * X + 2.0 + np.random.randn(50, 1) * 0.1  # y = 3.5x + 2 + noise

# Create a simple linear regression model using TensorFlow/Keras
model = tf.keras.Sequential([
    tf.keras.layers.Dense(1, input_shape=(1,))
])

# Compile the model
model.compile(optimizer='sgd',  # Using simpler optimizer
              loss='mean_squared_error',
              metrics=['mae'])

# Display model summary
print("\nModel Summary:")
model.summary()

# Train the model with fewer epochs
print("\nTraining the model...")
history = model.fit(X, y, epochs=10, verbose=1)

# Get the learned parameters
weights, bias = model.layers[0].get_weights()
print(f"\nLearned weight: {weights[0][0]:.3f}")
print(f"Learned bias: {bias[0]:.3f}")

# Make predictions
predictions = model.predict(X)

# Print final loss
final_loss = history.history['loss'][-1]
print(f"\nFinal loss: {final_loss:.6f}")

print("\nModel training completed successfully!")