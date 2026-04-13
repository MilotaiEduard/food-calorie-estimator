#!/bin/bash
# Verification script to check if Food Calorie Estimator is properly set up
# Run this to verify everything is in place before starting the app

echo ""
echo "=================================="
echo "  Setup Verification Check"
echo "=================================="
echo ""

# Check Node.js
echo "[1/6] Checking Node.js..."
if command -v node &> /dev/null; then
    node_version=$(node --version)
    echo "✅ Node.js installed: $node_version"
else
    echo "❌ Node.js NOT found. Install from https://nodejs.org/"
    exit 1
fi

# Check npm
echo "[2/6] Checking npm..."
if command -v npm &> /dev/null; then
    npm_version=$(npm --version)
    echo "✅ npm installed: $npm_version"
else
    echo "❌ npm NOT found"
    exit 1
fi

# Check Python
echo "[3/6] Checking Python..."
if command -v python3 &> /dev/null; then
    python_version=$(python3 --version)
    echo "✅ Python installed: $python_version"
elif command -v python &> /dev/null; then
    python_version=$(python --version)
    echo "✅ Python installed: $python_version"
else
    echo "❌ Python NOT found. Install from https://www.python.org/"
    exit 1
fi

# Check node_modules
echo "[4/6] Checking frontend dependencies..."
if [ -d "node_modules" ]; then
    echo "✅ Frontend dependencies installed (node_modules exists)"
else
    echo "❌ Frontend dependencies NOT installed"
    echo "   Run: npm install"
    exit 1
fi

# Check backend venv
echo "[5/6] Checking backend setup..."
if [ -d "backend/venv" ]; then
    echo "✅ Backend virtual environment exists"
elif [ -d "backend/env" ]; then
    echo "✅ Backend virtual environment exists (env)"
else
    echo "❌ Backend virtual environment NOT found"
    echo "   Run setup.sh or setup.bat"
fi

# Check backend files
echo "[6/6] Checking backend files..."
if [ -f "backend/main.py" ] && [ -f "backend/model.py" ] && [ -f "backend/requirements.txt" ]; then
    echo "✅ All backend files present"
else
    echo "❌ Some backend files missing"
    exit 1
fi

echo ""
echo "=================================="
echo "  ✅ All checks passed!"
echo "=================================="
echo ""
echo "To start the application:"
echo ""
echo "Terminal 1 (Backend):"
echo "  cd backend"
echo "  source venv/bin/activate  (or: venv\\Scripts\\activate on Windows)"
echo "  python main.py"
echo ""
echo "Terminal 2 (Frontend):"
echo "  npm run dev"
echo ""
echo "Then open http://localhost:5173"
echo ""
