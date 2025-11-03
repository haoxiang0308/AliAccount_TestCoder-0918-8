"""
A Keras model with one dense layer.
This file was created as per the request to create a Keras model with one dense layer
and save it to a randomly named .py file.
"""

import tensorflow as tf
from tensorflow import keras
from tensorflow.keras import layers

# Define a simple model with one dense layer
def create_model():
    """
    Creates a Keras model with one dense layer.
    
    Returns:
        A compiled Keras model with one dense layer.
    """
    # Create a sequential model with one dense layer
    model = keras.Sequential([
        layers.Dense(64, activation='relu', input_shape=(10,)),  # Input shape of 10, 64 neurons in the dense layer
        layers.Dense(1, activation='sigmoid')  # Output layer with sigmoid activation for binary classification
    ])
    
    # Compile the model
    model.compile(
        optimizer='adam',
        loss='binary_crossentropy',
        metrics=['accuracy']
    )
    
    return model

# Example usage (commented out to prevent execution issues)
# model = create_model()
# print(model.summary())

if __name__ == "__main__":
    print("Keras model with one dense layer defined in this file.")
    print("To use the model, call the create_model() function.")