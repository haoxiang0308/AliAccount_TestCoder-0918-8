import tensorflow as tf
import numpy as np
import random
import string

# Generate random filename
def generate_random_filename():
    letters = string.ascii_lowercase
    random_name = ''.join(random.choice(letters) for i in range(10))
    return f"{random_name}.py"

# Define the TensorFlow linear regression model script
script_content = '''import tensorflow as tf
import numpy as np

# Create sample data for linear regression
X = np.random.rand(100, 1).astype(np.float32)
y = 2 * X + 1 + np.random.randn(100, 1).astype(np.float32) * 0.1  # y = 2x + 1 + noise

# Build the model
model = tf.keras.Sequential([
    tf.keras.layers.Dense(1)
])

# Compile the model
model.compile(optimizer='sgd', loss='mean_squared_error')

# Train the model
print("Training the model...")
history = model.fit(X, y, epochs=50, verbose=0)

# Evaluate the model
loss = model.evaluate(X, y, verbose=0)
print(f"Final loss: {loss}")

# Print the learned parameters
weights, bias = model.layers[0].get_weights()
print(f"Learned weight: {weights[0][0]:.2f}, Learned bias: {bias[0]:.2f}")
'''

# Generate and save to random filename
random_filename = generate_random_filename()
with open(random_filename, 'w') as f:
    f.write(script_content)

print(f"TensorFlow script saved to: {random_filename}")