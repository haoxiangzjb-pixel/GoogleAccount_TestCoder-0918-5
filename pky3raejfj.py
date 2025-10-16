import os
# Set threading environment variables to avoid thread creation issues
os.environ['TF_NUM_INTEROP_THREADS'] = '1'
os.environ['TF_NUM_INTRAOP_THREADS'] = '1'

import tensorflow as tf
import numpy as np

# Generate some example data
X_train = np.random.rand(100, 1).astype(np.float32)
y_train = 3.5 * X_train + 2.0 + np.random.randn(100, 1).astype(np.float32) * 0.1

# Define the model
model = tf.keras.Sequential([
    tf.keras.layers.Dense(units=1, input_shape=(1,))
])

# Compile the model
model.compile(optimizer='sgd', loss='mean_squared_error')

# Train the model with fewer epochs to speed up execution
model.fit(X_train, y_train, epochs=10, verbose=1)

# Print model summary
model.summary()

# Save the model (optional)
# model.save('simple_linear_model.h5')