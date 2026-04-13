# 🚀 Quick Start Guide

Get the Food Calorie Estimator running in 2 minutes!

## ⚡ Super Quick (Windows Only)

```bash
setup.bat
```

Then follow the on-screen instructions.

---

## ⚡ Quick Manual Setup

### Terminal 1 - Backend

```bash
cd backend
python -m venv venv
venv\Scripts\activate
pip install -r requirements.txt
python main.py
```

### Terminal 2 - Frontend

```bash
npm install
npm run dev
```

### Open App

```
http://localhost:5173
```

---

## 🎯 Usage

1. **Upload** - Click to select a food image
2. **Analyze** - Click "✨ Estimate Calories"
3. **View Results** - See predicted food and calorie count
4. **History** - Check recent predictions on the right

---

## 📍 API Status

- **Frontend:** http://localhost:5173
- **Backend:** http://localhost:8000
- **API Docs:** http://localhost:8000/docs

---

## ❌ Issue?

See [INSTALLATION.md](./INSTALLATION.md) for detailed troubleshooting.

**Common fixes:**

- Backend not running? `cd backend && python main.py`
- Frontend not running? `npm run dev`
- Port in use? See INSTALLATION.md
- CORS error? Ensure both are running on same machine

---

**Demo ready! 🍕🎉**
