import tensorflow as tf
from tensorflow import keras
from tensorflow.keras import layers
import numpy as np

# Create a simple model with one dense layer
model = keras.Sequential([
    layers.Dense(10, activation='relu', input_shape=(5,))  # Dense layer with 10 units and ReLU activation
])

# Compile the model
model.compile(optimizer='adam',
              loss='sparse_categorical_crossentropy',
              metrics=['accuracy'])

# Print model summary
model.summary()

# Example of making predictions
sample_input = np.random.random((1, 5))
predictions = model.predict(sample_input)
print("Sample prediction:", predictions)

# Save the model (if needed)
# model.save('my_model.h5')