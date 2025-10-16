import random
import string

# Generate a random filename
def generate_random_filename():
    letters = string.ascii_lowercase
    return ''.join(random.choice(letters) for i in range(10)) + '.py'

# Create the TensorFlow linear regression script content
script_content = '''import tensorflow as tf
import numpy as np

# Simple linear regression model
def create_linear_model():
    # Create model
    model = tf.keras.Sequential([
        tf.keras.layers.Dense(1, input_shape=(1,), name='linear_layer')
    ])
    
    # Compile model
    model.compile(
        optimizer='adam',
        loss='mean_squared_error',
        metrics=['mae']
    )
    
    return model

# Example usage (commented out)
# model = create_linear_model()
# 
# # Generate some sample data
# X_train = np.random.randn(100, 1).astype(np.float32)
# y_train = 2 * X_train + 1 + 0.1 * np.random.randn(100, 1).astype(np.float32)
# 
# # Train the model
# # model.fit(X_train, y_train, epochs=10, verbose=1)
# 
# print("Linear regression model created successfully!")
'''

# Generate random filename and save the script
random_filename = generate_random_filename()
with open(random_filename, 'w') as f:
    f.write(script_content)

print(f"TensorFlow linear regression script saved to: {random_filename}")