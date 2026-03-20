#!/bin/bash

# Update script for the Trading MT5 Docker environment
echo "[1/4] Pulling latest changes from Git..."
git pull origin main

echo "[2/4] Stopping current containers..."
docker compose down

echo "[3/4] Rebuilding images with the latest changes..."
# Usa la cache de docker inteligentemente
docker compose build

echo "[4/4] Starting environment..."
docker compose up -d

echo "✅ Environment update complete!"
docker compose ps
