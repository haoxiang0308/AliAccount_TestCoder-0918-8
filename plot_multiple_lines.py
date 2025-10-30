import matplotlib.pyplot as plt
import numpy as np
import random
import string
import os

# Generate random data for multiple lines
x = np.linspace(0, 10, 100)

y1 = np.sin(x)
y2 = np.cos(x)
y3 = np.tan(x/2)
y4 = x * 0.5

# Create the plot with multiple lines
plt.figure(figsize=(10, 6))
plt.plot(x, y1, label='sin(x)', linewidth=2)
plt.plot(x, y2, label='cos(x)', linewidth=2)
plt.plot(x, y3, label='tan(x/2)', linewidth=2)
plt.plot(x, y4, label='0.5x', linewidth=2)

# Add labels and title
plt.xlabel('X-axis')
plt.ylabel('Y-axis')
plt.title('Multiple Lines Plot')
plt.legend()
plt.grid(True)

# Generate a random filename
random_name = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
filename = f"{random_name}.png"

# Save the plot to the file
plt.savefig(filename)
print(f"Plot saved to {filename}")

# Show the plot
plt.show()