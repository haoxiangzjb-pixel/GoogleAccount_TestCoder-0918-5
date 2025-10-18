import tensorflow as tf
import numpy as np
import random
import string
import os

def generate_random_filename():
    """Generate a random filename with .py extension"""
    letters = string.ascii_lowercase
    random_name = ''.join(random.choice(letters) for i in range(10))
    return f"{random_name}.py"

def create_linear_regression_script():
    """Create the content for the linear regression model script"""
    script_content = '''import tensorflow as tf
import numpy as np

# Generate random data for demonstration
def generate_data(num_samples=100):
    X = np.random.randn(num_samples, 1).astype(np.float32)
    # Linear relationship: y = 2*x + 1 + noise
    y = 2 * X + 1 + 0.1 * np.random.randn(num_samples, 1).astype(np.float32)
    return X, y

# Generate training data
X_train, y_train = generate_data(1000)

# Create a simple linear regression model
model = tf.keras.Sequential([
    tf.keras.layers.Dense(1, input_shape=(1,))
])

# Compile the model
model.compile(
    optimizer='adam',
    loss='mean_squared_error',
    metrics=['mae']
)

# Display model architecture
print("Model Architecture:")
model.summary()

# Train the model
print("\\nTraining the model...")
history = model.fit(X_train, y_train, epochs=50, verbose=0)

# Evaluate the model
print("\\nFinal loss:", history.history['loss'][-1])

# Make a prediction
sample_input = np.array([[1.0]], dtype=np.float32)
prediction = model.predict(sample_input)
print(f"\\nPrediction for input {sample_input[0][0]}: {prediction[0][0]}")

# Print the learned parameters
weights, bias = model.layers[0].get_weights()
print(f"Learned weight: {weights[0][0]}")
print(f"Learned bias: {bias[0]}")
'''
    return script_content

# Generate random filename
filename = generate_random_filename()

# Create the script content
script_content = create_linear_regression_script()

# Write the content to the randomly named file
with open(filename, 'w') as f:
    f.write(script_content)

print(f"TensorFlow linear regression model script saved to: {filename}")