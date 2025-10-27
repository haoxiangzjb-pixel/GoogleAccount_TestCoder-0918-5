import tensorflow as tf
import numpy as np
import random
import string

# Define a simple linear regression model
def create_linear_model():
    model = tf.keras.Sequential([
        tf.keras.layers.Dense(1, input_shape=(1,), name='linear_layer')
    ])
    return model

# Create the model
model = create_linear_model()

# Compile the model
model.compile(
    optimizer='adam',
    loss='mean_squared_error',
    metrics=['mean_absolute_error']
)

# Print model summary
print("Linear Regression Model Summary:")
model.summary()

# Generate a random filename
random_name = 'linear_model_' + ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.py'

# Create content for the randomly named file
script_content = '''import tensorflow as tf

# Simple linear regression model
model = tf.keras.Sequential([
    tf.keras.layers.Dense(1, input_shape=(1,), name='linear_layer')
])

# Compile the model
model.compile(
    optimizer='adam',
    loss='mean_squared_error',
    metrics=['mean_absolute_error']
)

print("Simple Linear Regression Model Created!")
print("Model Summary:")
model.summary()
'''

# Write the script to the randomly named file
with open(random_name, 'w') as f:
    f.write(script_content)

print(f"TensorFlow linear regression model script saved as: {random_name}")
print("The script contains code to build a simple linear regression model with TensorFlow/Keras.")