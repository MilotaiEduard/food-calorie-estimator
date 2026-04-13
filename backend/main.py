from fastapi import FastAPI, File, UploadFile, HTTPException
from fastapi.middleware.cors import CORSMiddleware
from PIL import Image
import io
import numpy as np
from model import predict_food_label

app = FastAPI(title="Food Calorie Estimator")

# Add CORS middleware
app.add_middleware(
    CORSMiddleware,
    allow_origins=["*"],
    allow_credentials=True,
    allow_methods=["*"],
    allow_headers=["*"],
)

# Calorie mapping dictionary
CALORIE_MAP = {
    "pizza": 266,
    "burger": 295,
    "salad": 150,
    "apple": 52,
    "banana": 96,
    "hotdog": 280,
    "fries": 365,
    "chicken": 165,
    "sandwich": 250,
    "donut": 270,
}


@app.get("/")
async def root():
    """Health check endpoint"""
    return {"message": "Food Calorie Estimator API is running"}


@app.post("/predict")
async def predict(file: UploadFile = File(...)):
    """
    Predict food label and calories from an uploaded image.
    
    Args:
        file: Image file (multipart/form-data)
    
    Returns:
        JSON with predicted food label and calories
    """
    try:
        # Read image file
        contents = await file.read()
        image = Image.open(io.BytesIO(contents))
        
        # Resize image to 224x224
        image = image.resize((224, 224))
        
        # Convert to RGB if needed
        if image.mode != "RGB":
            image = image.convert("RGB")
        
        # Predict food label
        food_label = predict_food_label(image)
        
        # Get calories from mapping
        calories = CALORIE_MAP.get(food_label.lower(), 200)
        
        # Calculate confidence (for UI purposes - mock value)
        confidence = np.random.uniform(0.75, 0.95)
        
        return {
            "food": food_label,
            "calories": calories,
            "confidence": round(confidence, 2)
        }
    
    except Exception as e:
        raise HTTPException(status_code=400, detail=f"Error processing image: {str(e)}")


if __name__ == "__main__":
    import uvicorn
    uvicorn.run(app, host="0.0.0.0", port=8000)
