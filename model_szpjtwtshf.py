import torch
import torch.nn as nn
import torch.nn.functional as F
import random
import string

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
        # First hidden layer with ReLU activation and batch normalization
        x = F.relu(self.bn1(self.fc1(x)))
        x = self.dropout(x)
        
        # Second hidden layer with ReLU activation and batch normalization
        x = F.relu(self.bn2(self.fc2(x)))
        x = self.dropout(x)
        
        # Output layer with sigmoid activation for binary classification
        x = torch.sigmoid(self.fc3(x))
        
        return x

def create_random_filename():
    """Generate a random filename for the model file."""
    letters = string.ascii_lowercase
    random_string = ''.join(random.choice(letters) for i in range(10))
    return f"model_{random_string}.py"

if __name__ == "__main__":
    # Example usage
    input_size = 10  # Example: 10 features
    model = BinaryClassifier(input_size)
    
    print(f"Model created with input size {input_size}")
    print(model)
    
    # Create a random input tensor to test the model
    test_input = torch.randn(5, input_size, device='cpu')  # Batch of 5 samples, explicitly on CPU
    output = model(test_input)
    print(f"Output shape: {output.shape}")
    print(f"Sample output: {output.flatten()[:3].detach().cpu().numpy()}")  # Show first 3 outputs
    
    # Generate random filename and save this script with that name
    import os
    import shutil
    
    random_filename = create_random_filename()
    output_path = os.path.join("/workspace", random_filename)
    
    # Copy this script to the new random filename
    shutil.copy(__file__, output_path)
    print(f"Model script saved as: {output_path}")