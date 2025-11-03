import tensorflow as tf
from tensorflow import keras
from tensorflow.keras import layers
import numpy as np

print("Creating a Keras model with one dense layer...")

# Create a simple model with one dense layer using the Functional API
inputs = keras.Input(shape=(5,))  # Input shape: 5 features
outputs = layers.Dense(10, activation='relu')(inputs)  # One dense layer with 10 neurons
model = keras.Model(inputs=inputs, outputs=outputs)

# Compile the model
model.compile(optimizer='adam',
              loss='sparse_categorical_crossentropy',
              metrics=['accuracy'])

# Display model summary
model.summary()

print("Keras model with one dense layer created successfully!")
print("Model summary displayed above.")