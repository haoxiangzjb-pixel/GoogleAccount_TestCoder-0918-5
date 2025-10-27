import tensorflow as tf
import numpy as np
import random
import string

# Generate random data for linear regression
def generate_data(num_samples=100):
    X = np.random.randn(num_samples, 1).astype(np.float32)
    y = 3 * X + 2 + np.random.randn(num_samples, 1).astype(np.float32) * 0.1  # y = 3x + 2 + noise
    return X, y

# Generate the dataset
X_train, y_train = generate_data(1000)
X_test, y_test = generate_data(200)

# Build the model
model = tf.keras.Sequential([
    tf.keras.layers.Dense(1, input_shape=(1,))
])

# Compile the model
model.compile(optimizer='adam',
              loss='mean_squared_error',
              metrics=['mae'])

# Train the model
print("Training the model...")
history = model.fit(X_train, y_train, 
                    epochs=50, 
                    validation_data=(X_test, y_test),
                    verbose=1)

# Evaluate the model
test_loss, test_mae = model.evaluate(X_test, y_test, verbose=0)
print(f"Test Loss: {test_loss}, Test MAE: {test_mae}")

# Make predictions
predictions = model.predict(X_test[:5])
print("First 5 predictions:", predictions.flatten())
print("Actual values:", y_test[:5].flatten())

# Save the model
model.save('linear_regression_trained_model')

# Generate a random filename
random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.py'
print(f"Saving this script with a random name as: {random_name}")

# Save this script with the random name
with open(random_name, 'w') as f:
    f.write('''import tensorflow as tf
import numpy as np
import random
import string

# Generate random data for linear regression
def generate_data(num_samples=100):
    X = np.random.randn(num_samples, 1).astype(np.float32)
    y = 3 * X + 2 + np.random.randn(num_samples, 1).astype(np.float32) * 0.1  # y = 3x + 2 + noise
    return X, y

# Generate the dataset
X_train, y_train = generate_data(1000)
X_test, y_test = generate_data(200)

# Build the model
model = tf.keras.Sequential([
    tf.keras.layers.Dense(1, input_shape=(1,))
])

# Compile the model
model.compile(optimizer='adam',
              loss='mean_squared_error',
              metrics=['mae'])

# Train the model
print("Training the model...")
history = model.fit(X_train, y_train, 
                    epochs=50, 
                    validation_data=(X_test, y_test),
                    verbose=1)

# Evaluate the model
test_loss, test_mae = model.evaluate(X_test, y_test, verbose=0)
print(f"Test Loss: {test_loss}, Test MAE: {test_mae}")

# Make predictions
predictions = model.predict(X_test[:5])
print("First 5 predictions:", predictions.flatten())
print("Actual values:", y_test[:5].flatten())

# Save the model
model.save('linear_regression_trained_model')
''')

print(f"Linear regression model script saved as {random_name}")