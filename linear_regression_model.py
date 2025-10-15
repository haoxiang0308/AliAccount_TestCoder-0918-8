import tensorflow as tf
import numpy as np

# Generate random data for demonstration
X_train = np.random.rand(100, 1).astype(np.float32)
y_train = 2 * X_train + 1 + 0.1 * np.random.randn(100, 1).astype(np.float32)

# Define the model
model = tf.keras.Sequential([
    tf.keras.layers.Dense(units=1, input_shape=[1])
])

# Compile the model
model.compile(optimizer='sgd', loss='mean_squared_error')

# Train the model
print("Training the model...")
model.fit(X_train, y_train, epochs=100, verbose=0)

# Print the learned parameters
weights, biases = model.layers[0].get_weights()
print(f"Learned parameters: Weight = {weights[0][0]:.2f}, Bias = {biases[0]:.2f}")

# Save the trained model
model.save('/workspace/trained_linear_model.h5')
print("Model saved to 'trained_linear_model.h5'.")