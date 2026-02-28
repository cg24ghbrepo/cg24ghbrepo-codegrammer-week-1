#!/bin/bash
# ============================================================
#  CODEGRAMMER — Week 1 Setup
#  Run this once before anything else
# ============================================================

set -e

echo ""
echo "============================================"
echo "  CODEGRAMMER — Setup Script"
echo "============================================"
echo ""

# Node.js check
if ! command -v node &> /dev/null; then
  echo "[1/4] Installing Node.js..."
  curl -fsSL https://deb.nodesource.com/setup_20.x | sudo -E bash -
  sudo apt install -y nodejs
else
  echo "[1/4] Node.js already installed: $(node --version)"
fi

# Python check
if ! command -v python3 &> /dev/null; then
  echo "[2/4] Installing Python 3..."
  sudo apt install -y python3 python3-pip
else
  echo "[2/4] Python already installed: $(python3 --version)"
fi

# g++ check
if ! command -v g++ &> /dev/null; then
  echo "[3/4] Installing g++..."
  sudo apt install -y build-essential
else
  echo "[3/4] g++ already installed: $(g++ --version | head -1)"
fi

# PM2 check
if ! command -v pm2 &> /dev/null; then
  echo "[4/4] Installing PM2..."
  sudo npm install -g pm2
else
  echo "[4/4] PM2 already installed: $(pm2 --version)"
fi

# Compile C++
echo ""
echo "Compiling C++ service..."
g++ -O2 -o service_cpp service.cpp
echo "Compiled: ./service_cpp"

echo ""
echo "============================================"
echo "  All done. Now run:  ./start.sh"
echo "============================================"
echo ""
