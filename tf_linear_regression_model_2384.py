import tensorflow as tf
import numpy as np
import matplotlib.pyplot as plt

# Set random seed for reproducibility
tf.random.set_seed(42)
np.random.seed(42)

# Generate synthetic data for linear regression
num_samples = 1000
X = np.random.randn(num_samples, 1).astype(np.float32)
# True parameters: y = 2.5 * x + 1.0 + noise
true_weights = 2.5
true_bias = 1.0
noise = 0.1 * np.random.randn(num_samples, 1).astype(np.float32)
y = true_weights * X + true_bias + noise

print(f"Generated {num_samples} samples for linear regression")
print(f"True weights: {true_weights}, True bias: {true_bias}")

# Create the model using Keras Sequential API
model = tf.keras.Sequential([
    tf.keras.layers.Dense(units=1, input_shape=(1,), name='linear_layer')
])

# Compile the model
model.compile(
    optimizer='adam',
    loss='mean_squared_error',
    metrics=['mae']  # mean absolute error
)

# Display model summary
model.summary()

# Train the model
print("\nTraining the model...")
history = model.fit(
    X, y,
    epochs=100,
    batch_size=32,
    validation_split=0.2,
    verbose=1
)

# Get the learned parameters
learned_weights = model.get_weights()[0][0][0]
learned_bias = model.get_weights()[1][0]
print(f"\nLearned weights: {learned_weights:.4f}")
print(f"Learned bias: {learned_bias:.4f}")
print(f"True weights: {true_weights}, True bias: {true_bias}")

# Make predictions
predictions = model.predict(X)

# Plot the results
plt.figure(figsize=(12, 4))

# Plot training history
plt.subplot(1, 2, 1)
plt.plot(history.history['loss'], label='Training Loss')
plt.plot(history.history['val_loss'], label='Validation Loss')
plt.title('Model Loss Over Epochs')
plt.xlabel('Epoch')
plt.ylabel('Loss')
plt.legend()

# Plot data and predictions
plt.subplot(1, 2, 2)
plt.scatter(X, y, alpha=0.5, label='Actual Data', s=10)
plt.scatter(X, predictions, alpha=0.5, label='Predictions', s=10)
plt.title('Actual vs Predicted Values')
plt.xlabel('X')
plt.ylabel('y')
plt.legend()

plt.tight_layout()
plt.show()

print("\nModel training completed successfully!")
print(f"Model saved implicitly as the script defines and trains it.")