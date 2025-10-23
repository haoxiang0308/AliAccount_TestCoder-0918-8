import random
import string

def create_random_filename():
    """Generate a random filename for the model file"""
    letters = string.ascii_lowercase
    random_string = ''.join(random.choice(letters) for i in range(10))
    return f"model_{random_string}.py"

# Generate a random filename
random_filename = create_random_filename()
print(f"Creating model file: {random_filename}")

# Save the model architecture to the randomly named file
with open(random_filename, 'w') as f:
    f.write('# PyTorch Binary Classification Model\n\n')
    f.write('import torch\n')
    f.write('import torch.nn as nn\n')
    f.write('import torch.nn.functional as F\n\n')
    f.write('class BinaryClassifier(nn.Module):\n')
    f.write('    """\n    A simple neural network for binary classification\n    """\n')
    f.write('    def __init__(self, input_size, hidden_size1=64, hidden_size2=32, dropout_rate=0.2):\n')
    f.write('        super(BinaryClassifier, self).__init__()\n')
    f.write('        \n')
    f.write('        # Define the layers\n')
    f.write('        self.fc1 = nn.Linear(input_size, hidden_size1)\n')
    f.write('        self.fc2 = nn.Linear(hidden_size1, hidden_size2)\n')
    f.write('        self.fc3 = nn.Linear(hidden_size2, 1)  # Output layer for binary classification\n')
    f.write('        \n')
    f.write('        # Dropout for regularization\n')
    f.write('        self.dropout = nn.Dropout(dropout_rate)\n')
    f.write('        \n')
    f.write('        # Batch normalization\n')
    f.write('        self.bn1 = nn.BatchNorm1d(hidden_size1)\n')
    f.write('        self.bn2 = nn.BatchNorm1d(hidden_size2)\n')
    f.write('    \n')
    f.write('    def forward(self, x):\n')
    f.write('        # First layer with ReLU activation and batch norm\n')
    f.write('        x = F.relu(self.bn1(self.fc1(x)))\n')
    f.write('        x = self.dropout(x)\n')
    f.write('        \n')
    f.write('        # Second layer with ReLU activation and batch norm\n')
    f.write('        x = F.relu(self.bn2(self.fc2(x)))\n')
    f.write('        x = self.dropout(x)\n')
    f.write('        \n')
    f.write('        # Output layer with sigmoid activation for binary classification\n')
    f.write('        x = torch.sigmoid(self.fc3(x))\n')
    f.write('        \n')
    f.write('        return x\n')

print(f"Model saved to: {random_filename}")