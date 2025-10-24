import torch
import torch.nn as nn
import torch.nn.functional as F
import torch.optim as optim

class BinaryClassifier(nn.Module):
    """
    A simple neural network for binary classification.
    This model has an input layer, two hidden layers, and an output layer.
    """
    def __init__(self, input_size):
        super(BinaryClassifier, self).__init__()
        # First hidden layer
        self.fc1 = nn.Linear(input_size, 128)
        # Second hidden layer
        self.fc2 = nn.Linear(128, 64)
        # Output layer (single output for binary classification)
        self.fc3 = nn.Linear(64, 1)
        # Dropout for regularization
        self.dropout = nn.Dropout(0.2)
        
    def forward(self, x):
        # Apply ReLU activation to first layer
        x = F.relu(self.fc1(x))
        # Apply dropout
        x = self.dropout(x)
        # Apply ReLU activation to second layer
        x = F.relu(self.fc2(x))
        # Apply dropout
        x = self.dropout(x)
        # Output layer with sigmoid activation for binary classification
        x = torch.sigmoid(self.fc3(x))
        return x

# Example usage and training loop
if __name__ == "__main__":
    # Define model with input size of 10 features
    model = BinaryClassifier(input_size=10)
    
    # Example: Create dummy data
    X = torch.randn(32, 10)  # 32 samples, 10 features each
    y = torch.randint(0, 2, (32, 1)).float()  # 32 binary labels
    
    # Define loss function and optimizer
    criterion = nn.BCELoss()  # Binary Cross Entropy Loss
    optimizer = optim.Adam(model.parameters(), lr=0.001)
    
    # Training loop example
    model.train()
    for epoch in range(10):
        optimizer.zero_grad()
        outputs = model(X)
        loss = criterion(outputs, y)
        loss.backward()
        optimizer.step()
        print(f'Epoch [{epoch+1}/10], Loss: {loss.item():.4f}')
    
    print("Model training completed!")
    
    # Example of making predictions
    model.eval()
    with torch.no_grad():
        test_data = torch.randn(5, 10)  # 5 test samples
        predictions = model(test_data)
        predicted_classes = (predictions > 0.5).float()
        print(f"Test predictions: {predicted_classes.flatten()}")