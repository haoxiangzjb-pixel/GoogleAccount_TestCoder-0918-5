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
        self.fc1 = nn.Linear(input_size, hidden_size1)  # First hidden layer
        self.fc2 = nn.Linear(hidden_size1, hidden_size2)  # Second hidden layer
        self.fc3 = nn.Linear(hidden_size2, 1)  # Output layer (1 output for binary classification)
        
        # Dropout for regularization
        self.dropout = nn.Dropout(dropout_rate)
        
        # Batch normalization
        self.bn1 = nn.BatchNorm1d(hidden_size1)
        self.bn2 = nn.BatchNorm1d(hidden_size2)
    
    def forward(self, x):
        # First layer with ReLU activation and batch normalization
        x = F.relu(self.bn1(self.fc1(x)))
        x = self.dropout(x)
        
        # Second layer with ReLU activation and batch normalization
        x = F.relu(self.bn2(self.fc2(x)))
        x = self.dropout(x)
        
        # Output layer with sigmoid activation for binary classification
        x = torch.sigmoid(self.fc3(x))
        
        return x

# Example usage and training loop
if __name__ == "__main__":
    # Define model parameters
    input_size = 10  # Number of input features
    learning_rate = 0.001
    
    # Create model instance
    model = BinaryClassifier(input_size=input_size)
    
    # Define loss function and optimizer
    criterion = nn.BCELoss()  # Binary Cross Entropy Loss
    optimizer = optim.Adam(model.parameters(), lr=learning_rate)
    
    # Print model architecture
    print("Model Architecture:")
    print(model)
    
    # Example forward pass with random data
    sample_input = torch.randn(32, input_size)  # Batch of 32 samples with 10 features each
    output = model(sample_input)
    print(f"\nInput shape: {sample_input.shape}")
    print(f"Output shape: {output.shape}")
    print(f"Sample output (first 5 values): {output[:5].flatten()}")
    
    # Example training step (with random data)
    print("\nExample training step:")
    model.train()
    optimizer.zero_grad()
    
    # Generate random target labels (0 or 1)
    targets = torch.randint(0, 2, (32, 1)).float()
    
    # Forward pass
    predictions = model(sample_input)
    
    # Calculate loss
    loss = criterion(predictions, targets)
    print(f"Loss: {loss.item():.4f}")
    
    # Backward pass
    loss.backward()
    optimizer.step()
    print("Training step completed!")