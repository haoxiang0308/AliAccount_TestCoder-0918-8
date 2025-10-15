import tensorflow as tf
from tensorflow import keras
from tensorflow.keras import layers

# Create a Sequential model with one dense layer
model = keras.Sequential([
    layers.Dense(64, activation='relu', input_shape=(32,))  # Single dense layer with 64 neurons
])

# Display model summary
model.summary()

# Example of how to compile the model
model.compile(optimizer='adam',
              loss='mean_squared_error',
              metrics=['accuracy'])

print("Keras model with one dense layer created successfully!")