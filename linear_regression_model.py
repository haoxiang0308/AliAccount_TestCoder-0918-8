import tensorflow as tf
import numpy as np
import random
import os

# Set random seed for reproducibility
random.seed(42)
np.random.seed(42)
tf.random.set_seed(42)

# Generate random filename
def generate_random_filename():
    chars = 'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789'
    filename = ''.join(random.choice(chars) for _ in range(10)) + '.py'
    return filename

# Generate random data for linear regression
X = np.random.rand(100, 1).astype(np.float32)
y = 2 * X + 1 + np.random.normal(0, 0.1, (100, 1)).astype(np.float32)

# Create the model
model = tf.keras.Sequential([
    tf.keras.layers.Dense(units=1, input_shape=(1,))
])

# Compile the model
model.compile(optimizer='sgd', loss='mean_squared_error', metrics=['mae'])

# Train the model
print("Training the model...")
history = model.fit(X, y, epochs=100, verbose=0)

# Print final loss
print(f"Final loss: {history.history['loss'][-1]:.4f}")

# Create the TensorFlow script content
script_content = '''import tensorflow as tf
import numpy as np

# Generate random data for linear regression
X = np.random.rand(100, 1).astype(np.float32)
y = 2 * X + 1 + np.random.normal(0, 0.1, (100, 1)).astype(np.float32)

# Create the model
model = tf.keras.Sequential([
    tf.keras.layers.Dense(units=1, input_shape=(1,))
])

# Compile the model
model.compile(optimizer='sgd', loss='mean_squared_error', metrics=['mae'])

# Train the model
print("Training the model...")
history = model.fit(X, y, epochs=100, verbose=0)

# Print final loss
print(f"Final loss: {history.history['loss'][-1]:.4f}")

# The model has learned parameters close to the true values (slope=2, intercept=1)
print("Model weights (should be close to [2.0]):", model.get_weights()[0].flatten())
print("Model bias (should be close to [1.0]):", model.get_weights()[1])
'''

# Generate random filename and save the script
random_filename = generate_random_filename()
script_path = os.path.join('/workspace', random_filename)

with open(script_path, 'w') as f:
    f.write(script_content)

print(f"TensorFlow linear regression script saved as: {script_path}")
print("\\nScript content:")
print(script_content)