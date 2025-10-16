import tensorflow as tf
import numpy as np
import random
import os

# Set random seed for reproducibility
tf.random.set_seed(42)
np.random.seed(42)
random.seed(42)

def create_linear_regression_model():
    """
    Creates a simple linear regression model using TensorFlow
    """
    # Create a simple model with one dense layer (linear: y = wx + b)
    model = tf.keras.Sequential([
        tf.keras.layers.Dense(units=1, input_shape=[1])
    ])
    
    # Compile the model with optimizer, loss function, and metrics
    model.compile(
        optimizer='sgd',  # Stochastic Gradient Descent
        loss='mean_squared_error',  # For regression tasks
        metrics=['mae']  # Mean Absolute Error as additional metric
    )
    
    return model

def generate_sample_data(num_samples=100):
    """
    Generate sample data for linear regression: y = 2x + 1 + noise
    """
    x = np.random.uniform(-10, 10, size=(num_samples, 1))
    # True relationship: y = 2x + 1 + some noise
    y = 2 * x + 1 + np.random.normal(0, 0.1, size=(num_samples, 1))
    
    return x, y

def main():
    print("Creating linear regression model...")
    model = create_linear_regression_model()
    
    print("Model architecture:")
    model.summary()
    
    print("\nGenerating sample data...")
    x_train, y_train = generate_sample_data(num_samples=1000)
    x_test, y_test = generate_sample_data(num_samples=200)
    
    print(f"Training data shape: x={x_train.shape}, y={y_train.shape}")
    
    print("\nTraining the model...")
    history = model.fit(
        x_train, y_train,
        epochs=100,
        validation_data=(x_test, y_test),
        verbose=1
    )
    
    print("\nTraining completed!")
    
    # Evaluate the model
    test_loss, test_mae = model.evaluate(x_test, y_test, verbose=0)
    print(f"Test Loss (MSE): {test_loss:.4f}")
    print(f"Test MAE: {test_mae:.4f}")
    
    # Make a sample prediction
    sample_x = np.array([[5.0]])
    prediction = model.predict(sample_x, verbose=0)
    print(f"\nSample prediction: For x=5.0, predicted y={prediction[0][0]:.4f}")
    print(f"Expected (approx): y = 2*5.0 + 1 = 11.0")
    
    # Save the model
    model.save('linear_regression_trained_model')
    print("\nModel saved as 'linear_regression_trained_model'")

if __name__ == "__main__":
    main()