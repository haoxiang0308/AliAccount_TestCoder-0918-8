# Python script to create a scatter plot and save it with a random filename

import matplotlib.pyplot as plt
import numpy as np
import random
import string

# Generate sample data
np.random.seed(123)  # For reproducible results
x = np.random.normal(size=100)
y = 2*x + np.random.normal(size=100, scale=0.5)

# Create a random filename
random_string = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
filename = f'/workspace/plot_{random_string}.png'

# Create the scatter plot
plt.figure(figsize=(8, 6))
plt.scatter(x, y)
plt.title('Scatter Plot')
plt.xlabel('X Values')
plt.ylabel('Y Values')
plt.grid(True, alpha=0.3)

# Save the plot
plt.savefig(filename)
plt.close()

print(f"Scatter plot saved as: {filename}")