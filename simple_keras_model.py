import os
# Set environment variable to disable GPU
os.environ['CUDA_VISIBLE_DEVICES'] = '-1'

import tensorflow as tf
from tensorflow import keras
from tensorflow.keras import layers

print("Creating a Keras model with one dense layer...")

# Create a simple model with one dense layer
model = keras.Sequential([
    layers.Dense(10, activation='relu', input_shape=(5,))  # 5 input features, 10 neurons in dense layer
])

# Compile the model
model.compile(optimizer='adam',
              loss='mean_squared_error',
              metrics=['accuracy'])

# Display model summary
model.summary()

print("Keras model with one dense layer created successfully!")
print("Model has been created with the following properties:")
print(f"- Input shape: {model.input_shape}")
print(f"- Output shape: {model.output_shape}")
print(f"- Number of layers: {len(model.layers)}")
print(f"- Layer type: {type(model.layers[0]).__name__}")