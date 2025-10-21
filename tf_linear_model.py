import tensorflow as tf
import numpy as np
from datetime import datetime

def create_linear_regression_model():
    """
    Creates a simple linear regression model using TensorFlow
    """
    # Create a simple linear model: y = wx + b
    model = tf.keras.Sequential([
        tf.keras.layers.Dense(1, input_shape=(1,), name='linear_layer')
    ])
    
    # Compile the model with optimizer, loss function, and metrics
    model.compile(
        optimizer='sgd',
        loss='mean_squared_error',
        metrics=['mae']
    )
    
    return model

def main():
    print("Building a simple linear regression model with TensorFlow...")
    
    # Create the model
    model = create_linear_regression_model()
    
    # Print model summary
    print("\nModel Summary:")
    model.summary()
    
    # Generate a random filename based on timestamp to ensure uniqueness
    timestamp = datetime.now().strftime("%Y%m%d_%H%M%S_%f")
    random_filename = f"linear_model_{timestamp}.h5"
    
    # Save the model
    print(f"\nSaving the model as {random_filename}...")
    model.save(random_filename)
    print(f"Model saved successfully to {random_filename}")
    
    print(f"\nLinear regression model completed successfully!")
    print(f"Randomly named model file: {random_filename}")

if __name__ == "__main__":
    main()