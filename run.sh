#!/usr/bin/env bash
set -e
cd "$(dirname "$0")"

if ! command -v node >/dev/null 2>&1; then
  echo "[ERROR] Node.js is not installed. Please install Node.js 18+ from https://nodejs.org"
  exit 1
fi

if [ -f "dist/index.html" ]; then
  echo
  echo "Starting payroll app (ready-to-run version)..."
  echo "The browser will open automatically at: http://127.0.0.1:3000"
  echo "Keep this terminal open while using the app."
  echo
  ( sleep 2 && (open "http://127.0.0.1:3000" >/dev/null 2>&1 || xdg-open "http://127.0.0.1:3000" >/dev/null 2>&1 || python3 -m webbrowser "http://127.0.0.1:3000" >/dev/null 2>&1 || true) ) &
  node serve-dist.mjs
  exit 0
fi

if [ ! -d node_modules ]; then
  echo "Installing dependencies..."
  npm install --legacy-peer-deps
fi

echo
echo "Starting payroll app..."
echo "The browser will open automatically at: http://localhost:3000"
echo "Keep this terminal open while using the app."
echo

( sleep 4 && (open "http://localhost:3000" >/dev/null 2>&1 || xdg-open "http://localhost:3000" >/dev/null 2>&1 || python3 -m webbrowser "http://localhost:3000" >/dev/null 2>&1 || true) ) &

npm run dev
