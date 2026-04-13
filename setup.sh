#!/bin/bash

# Food Calorie Estimator - Quick Start Setup (macOS/Linux)
# This script sets up both frontend and backend

echo ""
echo "========================================"
echo "  Food Calorie Estimator - Setup"
echo "========================================"
echo ""

echo "[1/4] Setting up Backend..."
cd backend
echo "Creating virtual environment..."
python3 -m venv venv
source venv/bin/activate
echo "Installing backend dependencies..."
pip install -r requirements.txt
echo "Backend setup complete!"
echo ""

cd ..

echo "[2/4] Setting up Frontend..."
echo "Installing frontend dependencies..."
npm install
echo "Frontend setup complete!"
echo ""

echo "========================================"
echo "  Setup Complete!"
echo "========================================"
echo ""
echo "To run the application:"
echo ""
echo "Terminal 1 (Backend):"
echo "  cd backend"
echo "  source venv/bin/activate"
echo "  python main.py"
echo ""
echo "Terminal 2 (Frontend):"
echo "  npm run dev"
echo ""
echo "Then open http://localhost:5173 in your browser"
echo ""
