import tensorflow as tf
import numpy as np
import random
import string
import os

# Generate random data for linear regression
def generate_data(num_samples=100):
    X = np.random.randn(num_samples, 1).astype(np.float32)
    y = 3 * X + 2 + np.random.randn(num_samples, 1).astype(np.float32) * 0.1  # y = 3x + 2 + noise
    return X, y

# Generate a smaller dataset to run faster
X_train, y_train = generate_data(200)  # Reduced size
X_test, y_test = generate_data(50)     # Reduced size

# Build the model
model = tf.keras.Sequential([
    tf.keras.layers.Dense(1, input_shape=(1,))
])

# Compile the model
model.compile(optimizer='sgd',  # Using simpler optimizer
              loss='mean_squared_error',
              metrics=['mae'])

print("Training the model...")
# Train for fewer epochs to run faster
history = model.fit(X_train, y_train, 
                    epochs=10,  # Reduced epochs
                    validation_data=(X_test, y_test),
                    verbose=1)

# Evaluate the model
test_loss, test_mae = model.evaluate(X_test, y_test, verbose=0)
print(f"Test Loss: {test_loss}, Test MAE: {test_mae}")

# Make predictions
predictions = model.predict(X_test[:5])
print("First 5 predictions:", predictions.flatten())
print("Actual values:", y_test[:5].flatten())

# Generate a random filename
random_name = 'tf_linear_model_' + ''.join(random.choices(string.ascii_lowercase + string.digits, k=8)) + '.py'
print(f"Saving this script with a random name as: {random_name}")

# Save this script with the random name
with open(random_name, 'w') as f:
    f.write('''import tensorflow as tf
import numpy as np

# Generate random data for linear regression
def generate_data(num_samples=100):
    X = np.random.randn(num_samples, 1).astype(np.float32)
    y = 3 * X + 2 + np.random.randn(num_samples, 1).astype(np.float32) * 0.1  # y = 3x + 2 + noise
    return X, y

# Generate the dataset
X_train, y_train = generate_data(200)
X_test, y_test = generate_data(50)

# Build the model
model = tf.keras.Sequential([
    tf.keras.layers.Dense(1, input_shape=(1,))
])

# Compile the model
model.compile(optimizer='sgd',
              loss='mean_squared_error',
              metrics=['mae'])

print("Training the model...")
history = model.fit(X_train, y_train, 
                    epochs=10, 
                    validation_data=(X_test, y_test),
                    verbose=1)

# Evaluate the model
test_loss, test_mae = model.evaluate(X_test, y_test, verbose=0)
print(f"Test Loss: {test_loss}, Test MAE: {test_mae}")

# Make predictions
predictions = model.predict(X_test[:5])
print("First 5 predictions:", predictions.flatten())
print("Actual values:", y_test[:5].flatten())

print("Linear regression model completed successfully!")
''')

print(f"Linear regression model script saved as {random_name}")

# Verify the file was created
if os.path.exists(random_name):
    print(f"Successfully created {random_name} with TensorFlow linear regression code")
else:
    print("Error: File was not created")