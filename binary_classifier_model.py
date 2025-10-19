import torch
import torch.nn as nn
import torch.nn.functional as F
import random
import string

class BinaryClassifier(nn.Module):
    """
    A simple neural network for binary classification
    """
    def __init__(self, input_size, hidden_size=64):
        super(BinaryClassifier, self).__init__()
        self.fc1 = nn.Linear(input_size, hidden_size)
        self.fc2 = nn.Linear(hidden_size, hidden_size // 2)
        self.fc3 = nn.Linear(hidden_size // 2, 1)
        self.dropout = nn.Dropout(0.2)
        
    def forward(self, x):
        x = F.relu(self.fc1(x))
        x = self.dropout(x)
        x = F.relu(self.fc2(x))
        x = self.dropout(x)
        x = torch.sigmoid(self.fc3(x))
        return x

def create_random_filename():
    """Generate a random filename for the model file"""
    letters = string.ascii_lowercase
    random_name = ''.join(random.choice(letters) for i in range(10)) + '.py'
    return random_name

# Example usage
if __name__ == "__main__":
    # Create a model with 10 input features
    model = BinaryClassifier(input_size=10)
    
    # Generate a random input tensor for testing
    sample_input = torch.randn(5, 10)  # 5 samples, 10 features each
    output = model(sample_input)
    
    print("Model created successfully!")
    print(f"Input shape: {sample_input.shape}")
    print(f"Output shape: {output.shape}")
    print(f"Sample output: {output.flatten()}")
    
    # Generate random filename
    random_filename = create_random_filename()
    print(f"Model would be saved to: {random_filename}")