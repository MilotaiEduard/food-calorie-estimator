# 🍕 Food Calorie Estimator

A full-stack web application that uses machine learning to predict food types from images and estimate their calorie content. Built with React (Vite) frontend and FastAPI backend with TensorFlow/MobileNetV2.

## 📋 Architecture Overview

```
┌─────────────────┐
│   React UI      │ (Vite)
│  - Image Upload │
│  - Preview      │
│  - Results      │
│  - History      │
└────────┬────────┘
         │ HTTP POST
         │ /predict
         ▼
┌─────────────────┐
│   FastAPI       │
│   Backend       │
│  - File Upload  │
│  - Image Resize │
│  - ML Prediction│
│  - Calorie Map  │
└─────────────────┘
         │
         ▼
  ┌──────────────┐
  │ MobileNetV2  │
  │ (TensorFlow) │
  └──────────────┘
```

## 🚀 Quick Start

### Prerequisites

- Node.js 18+ and npm
- Python 3.8+
- pip or conda

### Backend Setup (Terminal 1)

1. Navigate to backend folder:

```bash
cd backend
```

2. Create virtual environment:

```bash
python -m venv venv
# On Windows:
venv\Scripts\activate
# On macOS/Linux:
source venv/bin/activate
```

3. Install dependencies:

```bash
pip install -r requirements.txt
```

4. Run server:

```bash
python main.py
```

The API will be available at `http://localhost:8000`

**Test the API:**

```bash
# Open in browser: http://localhost:8000/docs
```

### Frontend Setup (Terminal 2)

1. Navigate to project root:

```bash
npm install
```

2. Run development server:

```bash
npm run dev
```

The app will be available at `http://localhost:5173`

## 📁 Project Structure

```
food-calorie-estimator/
├── src/
│   ├── App.tsx          # Main React component
│   ├── App.css          # Styling
│   ├── main.tsx         # Entry point
│   └── index.css        # Global styles
├── backend/
│   ├── main.py          # FastAPI application
│   ├── model.py         # ML model wrapper
│   └── requirements.txt  # Python dependencies
├── package.json
├── vite.config.ts
├── tsconfig.json
└── README.md
```

## 🎯 Features

### Frontend

- 📸 Image upload with preview
- 🔄 Real-time loading state
- 📊 Display predicted food and calories
- 📋 History of recent predictions (last 10)
- 🎨 Modern UI with gradient design
- 📱 Responsive design (mobile-friendly)
- ⚡ Fast feedback with Vite dev server

### Backend

- 🚀 FastAPI with auto-generated API docs
- 🖼️ Image processing with PIL
- 🤖 MobileNetV2 model with ImageNet pretrained weights
- 📦 Calorie mapping database
- 🔒 CORS enabled for frontend communication
- 📝 Detailed error handling

## 🔌 API Endpoint

### POST `/predict`

Upload an image and get food prediction with calories.

**Request:**

```javascript
const formData = new FormData();
formData.append("file", imageFile);

fetch("http://localhost:8000/predict", {
  method: "POST",
  body: formData,
});
```

**Response:**

```json
{
  "food": "pizza",
  "calories": 266,
  "confidence": 0.87
}
```

**Error Response:**

```json
{
  "detail": "Error processing image: ..."
}
```

## 🧠 ML Model

The application uses **MobileNetV2** from TensorFlow:

- Pre-trained on ImageNet (1000+ classes)
- Lightweight and fast
- Runs on CPU efficiently
- Falls back to mock model if TensorFlow unavailable

**Supported Food Categories:**

- pizza, burger, salad
- apple, banana
- hotdog, fries, chicken
- sandwich, donut

_Note: Model predictions are based on ImageNet training, so accuracy depends on image quality and similarity to training data._

## 📊 Calorie Database

```python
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
```

_Calorie values are per typical serving._

## 🔧 Configuration

### Backend Port

Modify `backend/main.py` line 61:

```python
uvicorn.run(app, host="0.0.0.0", port=8000)  # Change port here
```

### Frontend API URL

Modify `src/App.tsx` line 56:

```typescript
fetch('http://localhost:8000/predict', {  // Change URL here
```

### CORS Settings

Modify `backend/main.py` lines 8-12 to restrict origins:

```python
app.add_middleware(
    CORSMiddleware,
    allow_origins=["http://localhost:5173"],  # Specify frontend URL
)
```

## 🧪 Testing

1. Start backend: `cd backend && python main.py`
2. Start frontend (in another terminal): `npm run dev`
3. Go to `http://localhost:5173`
4. Upload a food image
5. See predicted food and calories
6. Check history to see recent predictions

### Test with API Docs

```
http://localhost:8000/docs
```

### Test with curl

```bash
curl -X POST -F "file=@image.jpg" http://localhost:8000/predict
```

## 📦 Build & Deploy

### Build Frontend

```bash
npm run build
# Output in dist/ folder
```

### Serve Build

```bash
npm run preview
```

### Production Backend

Use Gunicorn:

```bash
pip install gunicorn
gunicorn -w 4 -k uvicorn.workers.UvicornWorker main:app
```

## ⚠️ Important Notes

- **Calorie Estimation**: Values are approximations based on average portions. Actual values vary.
- **ML Model**: Predictions depend on image quality. Clear, well-lit photos work best.
- **Performance**: First model load takes ~2-3 seconds. Subsequent predictions are faster.
- **Dependencies**: TensorFlow is ~400MB. First install takes time.

## 🆘 Troubleshooting

### "Failed to predict food" error

- Ensure backend is running on port 8000
- Check browser console for CORS errors
- Verify backend/main.py CORS settings

### TensorFlow not available

- App falls back to mock model
- Install: `pip install tensorflow`
- Try: `pip install --no-cache-dir tensorflow`

### Port already in use

- Change port in backend/main.py or vite.config.ts
- Or kill process: `lsof -i :8000` (macOS/Linux)

### CORS Error

Update backend/main.py:

```python
allow_origins=["*"],  # Allow all origins for development
```

## 📝 Customization

### Add More Foods

1. **backend/main.py** - Add calorie:

```python
CALORIE_MAP = {
    "pizza": 266,
    "burrito": 320,  # Add here
}
```

2. **backend/model.py** - Add mapping:

```python
elif any(word in label_lower for word in ["burrito"]):
    return "burrito"
```

### Change UI Colors

Edit `src/App.css`:

```css
background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
```

## 🔗 Dependencies

### Frontend

- react 19.2+
- react-dom 19.2+
- vite 8.0+

### Backend

- fastapi 0.104+
- uvicorn 0.24+
- pillow 10.1+
- numpy 1.24+
- tensorflow 2.14+
- python-multipart 0.0.6+

## 📄 License

MIT - Use freely for any purpose.

---

**Have fun! 🚀**
