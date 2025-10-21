import tensorflow as tf
import numpy as np
import os
from datetime import datetime

# Set random seed for reproducibility
tf.random.set_seed(42)
np.random.seed(42)

def create_linear_regression_model():
    """
    Creates a simple linear regression model using TensorFlow
    """
    # Create a simple linear model: y = wx + b
    model = tf.keras.Sequential([
        tf.keras.layers.Dense(1, input_shape=(1,), name='linear_layer')
    ])
    
    # Compile the model with optimizer, loss function, and metrics
    model.compile(
        optimizer='sgd',  # Using SGD instead of Adam for potentially faster convergence
        loss='mean_squared_error',
        metrics=['mae']
    )
    
    return model

def generate_sample_data(num_samples=100):
    """
    Generate sample data for linear regression: y = 2x + 1 + noise
    """
    X = np.random.randn(num_samples, 1).astype(np.float32)
    y = 2 * X + 1 + 0.1 * np.random.randn(num_samples, 1).astype(np.float32)
    
    return X, y

def main():
    print("Building a simple linear regression model with TensorFlow...")
    
    # Create the model
    model = create_linear_regression_model()
    
    # Print model summary
    print("\nModel Summary:")
    model.summary()
    
    # Generate sample data
    print("\nGenerating sample data...")
    X_train, y_train = generate_sample_data(100)  # Reduced dataset size
    X_test, y_test = generate_sample_data(20)
    
    # Train the model for just 1 epoch to ensure quick execution
    print("\nTraining the model...")
    history = model.fit(
        X_train, y_train,
        epochs=1,  # Just 1 epoch for quick execution
        batch_size=32,
        validation_split=0.2,
        verbose=1
    )
    
    # Evaluate the model
    print("\nEvaluating the model...")
    test_loss, test_mae = model.evaluate(X_test, y_test, verbose=0)
    print(f"Test Loss (MSE): {test_loss:.4f}")
    print(f"Test MAE: {test_mae:.4f}")
    
    # Make predictions
    print("\nMaking predictions...")
    sample_predictions = model.predict(X_test[:5])
    print("Sample predictions vs actual values:")
    for i in range(5):
        print(f"Input: {X_test[i][0]:.3f}, Predicted: {sample_predictions[i][0]:.3f}, Actual: {y_test[i][0]:.3f}")
    
    # Get the learned parameters
    weights, bias = model.layers[0].get_weights()
    print(f"\nLearned weight: {weights[0][0]:.3f} (true value: 2.0)")
    print(f"Learned bias: {bias[0]:.3f} (true value: 1.0)")
    
    # Generate a random filename based on timestamp
    timestamp = datetime.now().strftime("%Y%m%d_%H%M%S")
    random_filename = f"linear_model_{timestamp}.h5"
    
    # Save the model
    print(f"\nSaving the model as {random_filename}...")
    model.save(random_filename)
    print(f"Model saved successfully to {random_filename}")
    
    print(f"\nLinear regression model completed successfully!")
    print(f"Randomly named model file: {random_filename}")

if __name__ == "__main__":
    main()