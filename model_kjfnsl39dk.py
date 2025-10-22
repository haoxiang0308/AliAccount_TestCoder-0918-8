import torch
import torch.nn as nn
import torch.nn.functional as F

class BinaryClassifier(nn.Module):
    """
    A simple neural network for binary classification.
    """
    def __init__(self, input_size, hidden_size1=64, hidden_size2=32, dropout_rate=0.2):
        super(BinaryClassifier, self).__init__()
        
        # Define the layers
        self.fc1 = nn.Linear(input_size, hidden_size1)  # First hidden layer
        self.fc2 = nn.Linear(hidden_size1, hidden_size2)  # Second hidden layer
        self.fc3 = nn.Linear(hidden_size2, 1)  # Output layer (1 output for binary classification)
        
        # Dropout for regularization
        self.dropout = nn.Dropout(dropout_rate)
        
        # Batch normalization
        self.bn1 = nn.BatchNorm1d(hidden_size1)
        self.bn2 = nn.BatchNorm1d(hidden_size2)

    def forward(self, x):
        # Forward pass through the network
        x = F.relu(self.bn1(self.fc1(x)))  # Apply ReLU activation after first layer
        x = self.dropout(x)  # Apply dropout
        
        x = F.relu(self.bn2(self.fc2(x)))  # Apply ReLU activation after second layer
        x = self.dropout(x)  # Apply dropout
        
        x = torch.sigmoid(self.fc3(x))  # Sigmoid activation for binary classification
        return x

# Example usage:
# model = BinaryClassifier(input_size=10)  # For 10 input features
# print(model)