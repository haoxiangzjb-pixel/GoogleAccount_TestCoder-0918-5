import tensorflow as tf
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
