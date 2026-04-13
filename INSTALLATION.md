# 🍕 Food Calorie Estimator - Installation Guide

Complete step-by-step guide to set up the Food Calorie Estimator application.

## 📋 Prerequisites

Before starting, ensure you have:

### Required

- **Node.js 18+** - [Download](https://nodejs.org/)
- **Python 3.8+** - [Download](https://www.python.org/)
- **npm** (comes with Node.js)
- **pip** (comes with Python)

### Optional (for advanced users)

- Git (for version control)
- A code editor (VS Code recommended)

---

## ⚙️ Automatic Setup (Recommended)

### Windows

1. Open Command Prompt or PowerShell in the project folder
2. Run the setup script:

```bash
setup.bat
```

3. Follow the on-screen instructions

### macOS / Linux

1. Open Terminal in the project folder
2. Make the script executable:

```bash
chmod +x setup.sh
```

3. Run the setup script:

```bash
./setup.sh
```

4. Follow the on-screen instructions

---

## 🛠️ Manual Setup

If the automatic setup doesn't work, follow these steps.

### Step 1: Setup Backend

#### 1.1 Navigate to backend folder

```bash
cd backend
```

#### 1.2 Create virtual environment

**Windows:**

```bash
python -m venv venv
venv\Scripts\activate
```

**macOS/Linux:**

```bash
python3 -m venv venv
source venv/bin/activate
```

#### 1.3 Install dependencies

```bash
pip install -r requirements.txt
```

_This may take 3-5 minutes as TensorFlow is large (~400MB)_

#### 1.4 Verify installation

```bash
python -c "import tensorflow; print('TensorFlow OK')"
```

If TensorFlow fails, the app will use mock predictions (still works fine).

---

### Step 2: Setup Frontend

#### 2.1 Go back to project root

```bash
cd ..
```

#### 2.2 Install dependencies

```bash
npm install
```

#### 2.3 Verify installation

```bash
npm --version
npm list react
```

---

## 🚀 Running the Application

### Start the Backend

In Terminal 1:

```bash
cd backend
# Activate virtual environment first
# Windows:
venv\Scripts\activate
# macOS/Linux:
source venv/bin/activate

# Run server
python main.py
```

You should see:

```
INFO:     Uvicorn running on http://0.0.0.0:8000 (Press CTRL+C to quit)
```

### Start the Frontend

In Terminal 2 (keep Terminal 1 running):

```bash
npm run dev
```

You should see:

```
VITE v8.0.4  ready in 123 ms

➜  Local:   http://localhost:5173/
➜  press h to show help
```

### Access the Application

Open your browser and go to:

```
http://localhost:5173
```

---

## ✅ Testing the Setup

### 1. Test Backend API

Open: `http://localhost:8000/docs`

You should see Swagger UI with the `/predict` endpoint.

Try uploading a test image:

1. Click "Try it out" on `/predict`
2. Select a food image
3. Click "Execute"
4. Should get response with food and calories

### 2. Test Frontend

1. Go to `http://localhost:5173`
2. Click the upload area
3. Select a food image
4. Click "✨ Estimate Calories"
5. Should see result and confidence

---

## 🆘 Troubleshooting

### Problem: "ModuleNotFoundError: No module named 'fastapi'"

**Solution:**

```bash
cd backend
pip install -r requirements.txt
```

### Problem: "npm: command not found"

**Solution:** Node.js/npm not installed properly

1. Uninstall Node.js
2. Download from https://nodejs.org/
3. Reinstall (choose LTS version)
4. Restart terminal

### Problem: "Port 8000 already in use"

**Solution - Option A:** Kill existing process

Windows (PowerShell):

```powershell
netstat -ano | findstr :8000
taskkill /PID <PID> /F
```

macOS/Linux:

```bash
lsof -i :8000
kill -9 <PID>
```

**Solution - Option B:** Use different port

Edit `backend/main.py`:

```python
uvicorn.run(app, host="0.0.0.0", port=8001)  # Change 8000 to 8001
```

Then update `src/App.tsx`:

```typescript
fetch('http://localhost:8001/predict', {  // Update to 8001
```

### Problem: "Port 5173 already in use"

Edit `vite.config.ts`:

```typescript
export default defineConfig({
  server: {
    port: 5174, // Change port
  },
  // ...
});
```

### Problem: "CORS error" or "Failed to predict food"

**Solution:** Ensure backend is running on correct port

Check in browser console (F12):

- Look for "Access-Control" errors
- Verify backend URL in Network tab

Update `backend/main.py` if needed:

```python
allow_origins=["*"]  # Allow all origins
```

### Problem: "TensorFlow download failed"

**Solution:** Install with no cache

```bash
pip install --no-cache-dir tensorflow
```

If still fails, app will use mock predictions (checks pixel values instead).

### Problem: "Image upload not working"

**Solution:** Check:

1. File size < 50MB
2. File format: JPG, PNG, GIF, WebP
3. Browser console for errors (F12)
4. Backend logs for errors

### Problem: "Black screen" or "Loading forever"

**Solution:**

- Check browser console (F12) for errors
- Check terminal for backend logs
- Ensure backend is running: `http://localhost:8000`
- Hard refresh browser: Ctrl+Shift+R (Windows) or Cmd+Shift+R (Mac)

---

## 🔄 Restarting the Application

### Stop Running Servers

Press `Ctrl+C` in each terminal where backend/frontend is running.

### Start Again

1. Terminal 1:

```bash
cd backend
venv\Scripts\activate  # or source venv/bin/activate
python main.py
```

2. Terminal 2:

```bash
npm run dev
```

---

## 📦 Uninstalling / Cleaning Up

### Remove dependencies

```bash
# Backend
cd backend
rm -rf venv  # or rmdir /s venv (Windows)

# Frontend
cd ..
rm -rf node_modules  # or rmdir /s node_modules (Windows)
```

### Re-install fresh

```bash
# Run setup script again or manually
setup.bat  # or setup.sh
```

---

## 🔧 Advanced Configuration

### Change Model Behavior

Edit `backend/model.py` to:

- Add more food categories
- Change confidence thresholds
- Use different ML models

### Change API Port

Edit `backend/main.py`:

```python
uvicorn.run(app, host="0.0.0.0", port=8000)  # Change port
```

### Change Frontend Port

Edit `vite.config.ts`:

```typescript
export default defineConfig({
  server: {
    port: 5173, // Change port
  },
});
```

### Add More Foods

1. **backend/main.py** - Add calorie:

```python
CALORIE_MAP = {
    "pizza": 266,
    "taco": 170,  # Add here
}
```

2. **backend/model.py** - Add label mapping:

```python
elif any(word in label_lower for word in ["taco", "burrito"]):
    return "taco"
```

---

## 📝 Environment Variables (Optional)

For production, create `backend/.env`:

```
MODEL_PATH=/path/to/model
DEBUG=False
CORS_ORIGINS=https://yourdomain.com
```

---

## ✨ Next Steps

1. ✅ Installation complete
2. 🎯 Try uploading different food images
3. 📊 Check the prediction history
4. 🎨 Customize colors and UI in `src/App.css`
5. 🤖 Add more food categories
6. 🚀 Deploy to production

---

## 🆘 Getting Help

If you still have issues:

1. Read the main [README.md](./README.md)
2. Check terminal logs for error messages
3. Open browser console (F12) for frontend errors
4. Test API directly at `http://localhost:8000/docs`

---

**Good luck! Happy coding! 🚀**
