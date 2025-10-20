import torch
import torch.nn as nn
import torch.nn.functional as F
import torch.optim as optim

class BinaryClassifier(nn.Module):
    """
    A simple neural network for binary classification.
    """
    def __init__(self, input_size, hidden_size1=64, hidden_size2=32, dropout_rate=0.2):
        super(BinaryClassifier, self).__init__()
        
        # Define the layers
        self.fc1 = nn.Linear(input_size, hidden_size1)
        self.fc2 = nn.Linear(hidden_size1, hidden_size2)
        self.fc3 = nn.Linear(hidden_size2, 1)  # Output layer for binary classification
        
        # Dropout for regularization
        self.dropout = nn.Dropout(dropout_rate)
        
        # Batch normalization
        self.bn1 = nn.BatchNorm1d(hidden_size1)
        self.bn2 = nn.BatchNorm1d(hidden_size2)
    
    def forward(self, x):
        # First hidden layer with ReLU activation and batch normalization
        x = F.relu(self.bn1(self.fc1(x)))
        x = self.dropout(x)
        
        # Second hidden layer with ReLU activation and batch normalization
        x = F.relu(self.bn2(self.fc2(x)))
        x = self.dropout(x)
        
        # Output layer with sigmoid activation for binary classification
        x = torch.sigmoid(self.fc3(x))
        
        return x

def train_model(model, train_loader, epochs=10, learning_rate=0.001):
    """
    Train the binary classifier model.
    """
    # Define loss function and optimizer
    criterion = nn.BCELoss()  # Binary Cross Entropy Loss
    optimizer = optim.Adam(model.parameters(), lr=learning_rate)
    
    model.train()
    for epoch in range(epochs):
        total_loss = 0
        for batch_idx, (data, target) in enumerate(train_loader):
            optimizer.zero_grad()
            output = model(data)
            loss = criterion(output.squeeze(), target.float())
            loss.backward()
            optimizer.step()
            total_loss += loss.item()
        
        avg_loss = total_loss / len(train_loader)
        print(f'Epoch {epoch+1}/{epochs}, Loss: {avg_loss:.4f}')
    
    print("Training completed!")

def evaluate_model(model, test_loader):
    """
    Evaluate the binary classifier model.
    """
    model.eval()
    correct = 0
    total = 0
    with torch.no_grad():
        for data, target in test_loader:
            outputs = model(data)
            predicted = (outputs.squeeze() > 0.5).float()
            total += target.size(0)
            correct += (predicted == target.float()).sum().item()
    
    accuracy = 100 * correct / total
    print(f'Test Accuracy: {accuracy:.2f}%')
    return accuracy

# Example usage:
if __name__ == "__main__":
    # Example: Create a model for binary classification with 10 input features
    input_size = 10
    model = BinaryClassifier(input_size=input_size)
    
    print("Model architecture:")
    print(model)
    
    # Example: Create dummy data for demonstration
    # In practice, you would load your actual data
    X_sample = torch.randn(5, input_size)  # 5 samples, 10 features each
    print(f"\nSample input shape: {X_sample.shape}")
    print(f"Sample input:\n{X_sample}")
    
    # Get model prediction
    with torch.no_grad():
        output = model(X_sample)
        print(f"\nModel output shape: {output.shape}")
        print(f"Model predictions (probabilities):\n{output.squeeze()}")
        print(f"Predicted classes (threshold 0.5):\n{(output.squeeze() > 0.5).int()}")