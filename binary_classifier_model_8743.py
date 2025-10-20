import torch
import torch.nn as nn
import torch.nn.functional as F
import random
import string

class BinaryClassifier(nn.Module):
    """
    A simple neural network for binary classification.
    This model can be used for binary classification tasks.
    """
    def __init__(self, input_size, hidden_size=64):
        super(BinaryClassifier, self).__init__()
        # Define the layers of the neural network
        self.fc1 = nn.Linear(input_size, hidden_size)  # First fully connected layer
        self.fc2 = nn.Linear(hidden_size, hidden_size // 2)  # Second fully connected layer
        self.fc3 = nn.Linear(hidden_size // 2, 1)  # Output layer (1 output for binary classification)
        self.dropout = nn.Dropout(0.2)  # Dropout for regularization
        
    def forward(self, x):
        # Forward pass through the network
        x = F.relu(self.fc1(x))  # Apply ReLU activation to first layer
        x = self.dropout(x)  # Apply dropout
        x = F.relu(self.fc2(x))  # Apply ReLU activation to second layer
        x = self.dropout(x)  # Apply dropout
        x = torch.sigmoid(self.fc3(x))  # Apply sigmoid activation for binary output
        return x

# Example usage and testing
if __name__ == "__main__":
    # Generate a random input size for demonstration
    input_size = random.randint(5, 20)
    
    # Create an instance of the model
    model = BinaryClassifier(input_size=input_size)
    
    # Create a random input tensor (batch_size=1, input_size=input_size)
    sample_input = torch.randn(1, input_size)
    
    # Get model prediction
    output = model(sample_input)
    
    print(f"Binary Classifier Model")
    print(f"Input size: {input_size}")
    print(f"Model architecture: {model}")
    print(f"Sample input shape: {sample_input.shape}")
    print(f"Output (prediction): {output.item():.4f}")
    print(f"Output is {'Class 1' if output.item() > 0.5 else 'Class 0'}")
    
    # Save the model state dict
    model_filename = "binary_classifier_model.pth"
    torch.save(model.state_dict(), model_filename)
    print(f"Model saved as {model_filename}")