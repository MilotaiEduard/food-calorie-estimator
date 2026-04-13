"""
ML Model wrapper for food classification.
Uses MobileNetV2 from TensorFlow (pretrained on ImageNet).
Falls back to simple mock prediction if TensorFlow not available.
"""

import numpy as np
from PIL import Image

# Simple food labels and mapping (for mock mode)
FOOD_LABELS = ["pizza", "burger", "salad", "apple", "banana", "hotdog", "fries", "chicken", "sandwich", "donut"]

try:
    from tensorflow.keras.applications import MobileNetV2
    from tensorflow.keras.applications.mobilenet_v2 import preprocess_input, decode_predictions
    TENSORFLOW_AVAILABLE = True
except ImportError:
    TENSORFLOW_AVAILABLE = False
    print("TensorFlow not available. Using mock prediction model.")

# Load model if TensorFlow available
model = None
if TENSORFLOW_AVAILABLE:
    try:
        model = MobileNetV2(weights='imagenet')
    except Exception as e:
        print(f"Failed to load TensorFlow model: {e}. Using mock model.")
        TENSORFLOW_AVAILABLE = False


def predict_food_label(image):
    """
    Predict food label from an image.
    
    Args:
        image: PIL Image object (224x224, RGB)
    
    Returns:
        String label of predicted food
    """
    
    if TENSORFLOW_AVAILABLE and model is not None:
        return _predict_with_tensorflow(image)
    else:
        return _predict_mock(image)


def _predict_with_tensorflow(image):
    """Predict using MobileNetV2 model."""
    try:
        # Convert image to array
        img_array = np.array(image)
        
        # Add batch dimension
        img_array = np.expand_dims(img_array, axis=0)
        
        # Preprocess for MobileNetV2
        img_array = preprocess_input(img_array)
        
        # Predict
        predictions = model.predict(img_array, verbose=0)
        
        # Decode predictions (get top 1)
        decoded = decode_predictions(predictions, top=1)
        
        # Extract label
        label = decoded[0][0][1]  # Get label name
        
        # Map ImageNet label to our simple food categories
        label = _map_imagenet_to_food(label)
        
        return label
    
    except Exception as e:
        print(f"TensorFlow prediction error: {e}. Falling back to mock.")
        return _predict_mock(image)


def _map_imagenet_to_food(imagenet_label):
    """Map ImageNet labels to our simple food categories."""
    label_lower = imagenet_label.lower()
    
    # Simple keyword matching
    if any(word in label_lower for word in ["pizza", "pepperoni"]):
        return "pizza"
    elif any(word in label_lower for word in ["hamburger", "burger", "cheeseburger"]):
        return "burger"
    elif any(word in label_lower for word in ["salad", "green_salad"]):
        return "salad"
    elif any(word in label_lower for word in ["apple", "granny_smith"]):
        return "apple"
    elif any(word in label_lower for word in ["banana"]):
        return "banana"
    elif any(word in label_lower for word in ["hotdog", "hot_dog"]):
        return "hotdog"
    elif any(word in label_lower for word in ["french_fries", "fries", "fry"]):
        return "fries"
    elif any(word in label_lower for word in ["chicken", "drumstick", "wing"]):
        return "chicken"
    elif any(word in label_lower for word in ["sandwich", "club_sandwich"]):
        return "sandwich"
    elif any(word in label_lower for word in ["donut", "doughnut"]):
        return "donut"
    else:
        # Default to a random food item
        return "pizza"


def _predict_mock(image):
    """
    Simple mock prediction - randomly select from food labels.
    In production, this would use a real model.
    """
    # Get pixel average for simple "feature"
    img_array = np.array(image)
    avg_pixel = np.mean(img_array)
    
    # Use pixel value to deterministically pick a food
    seed = int(avg_pixel) % len(FOOD_LABELS)
    return FOOD_LABELS[seed]
