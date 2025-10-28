import tensorflow as tf
import numpy as np
import random
import os

# Set random seed for reproducibility
random.seed(42)
np.random.seed(42)
tf.random.set_seed(42)

# Generate random filename
def generate_random_filename():
    import string
    letters = string.ascii_lowercase
    return ''.join(random.choice(letters) for i in range(10)) + '.py'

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
history = model.fit(X, y, epochs=100, verbose=0)

# Print final loss
print(f"Final loss: {history.history['loss'][-1]:.4f}")

# Generate a random filename for the script
random_filename = generate_random_filename()
print(f"Saving model script as: {random_filename}")

# Save this script with the random filename
script_content = '''import tensorflow as tf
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
history = model.fit(X, y, epochs=100, verbose=0)

# Print final loss
print(f"Final loss: {{history.history['loss'][-1]:.4f}}")

# Make a prediction
sample_prediction = model.predict(X[:5])
print(f"Sample predictions: {{sample_prediction.flatten()}}")
print(f"Actual values: {{y[:5].flatten()}}")

print("Linear regression model training completed successfully!")
'''

# Write the script to the randomly generated filename
with open(random_filename, 'w') as f:
    f.write(script_content)

print(f"TensorFlow linear regression script saved as {random_filename}")
print("The script includes:")
print("- A simple linear regression model using TensorFlow/Keras")
print("- Randomly generated training data")
print("- Model compilation and training")
print("- Sample predictions")