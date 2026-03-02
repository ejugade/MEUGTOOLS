#!/bin/bash

echo "🚀 Starting MEUGTOOLS - All Services"
echo "====================================="
echo ""

# Kill any existing processes
pkill -f "vite\|react-scripts\|node.*server" 2>/dev/null
sleep 2

# Start landing page server
echo "1. Starting Landing Page (Port 8080)..."
cd /Users/eshajugade/MEUGTOOLS
PORT=8080 npm start &
sleep 1

# Start Study Abroad frontend + backend
echo "2. Starting Study Abroad (Frontend: 5174, Backend: 9200)..."
cd /Users/eshajugade/MEUGTOOLS/Study-Abroad_ME/client
npm run dev &
cd /Users/eshajugade/MEUGTOOLS/Study-Abroad_ME/server
npm start &
sleep 2

# Start UTA frontend + backend
echo "3. Starting UTA (Frontend: 3000, Backend: 5000)..."
cd /Users/eshajugade/MEUGTOOLS/UTA-ME-client
PORT=3000 npm start &
cd /Users/eshajugade/MEUGTOOLS/UTA-ME-server
npm start &
sleep 2

# Start Policy Exception frontend + backend
echo "4. Starting Policy Exception (Frontend: 3001, Backend: 8000)..."
cd /Users/eshajugade/MEUGTOOLS/ME-Policy-Exception-Petition/client
PORT=3001 npm start &
cd /Users/eshajugade/MEUGTOOLS/ME-Policy-Exception-Petition/server
npm start &
sleep 2

# Start Senior Design frontend + backend
echo "5. Starting Senior Design (Frontend: 5175, Backend: 9500)..."
cd /Users/eshajugade/MEUGTOOLS/ME_Senior_Design/client
npm run dev &
cd /Users/eshajugade/MEUGTOOLS/ME_Senior_Design/server
npm start &

sleep 3

echo ""
echo "✅ All Services Started!"
echo "========================================"
echo ""
echo "📍 Landing Page: http://localhost:8080"
echo ""
echo "📱 Individual Apps:"
echo "   Study Abroad:     http://localhost:5174"
echo "   UTA:              http://localhost:3000"
echo "   Policy Exception: http://localhost:3001"
echo "   Senior Design:    http://localhost:5175"
echo ""
echo "Press Ctrl+C to stop all services"
echo ""

# Wait for Ctrl+C
trap "echo ''; echo 'Stopping all services...'; pkill -f 'vite\|react-scripts\|node.*server'; exit" INT
wait
