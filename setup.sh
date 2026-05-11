#!/bin/bash
# Setup script for HASH256 GPU Miner v5

set -e  # Exit on error

echo "🚀 HASH256 GPU Miner v5 - Setup"
echo "================================"
echo ""

# Check Python
if ! command -v python3 &> /dev/null; then
    echo "❌ Python3 not found. Install Python 3.8+"
    exit 1
fi
echo "✅ Python3: $(python3 --version)"

# Check NVIDIA GPU
if ! command -v nvidia-smi &> /dev/null; then
    echo "❌ NVIDIA GPU not found. Install NVIDIA driver."
    exit 1
fi
echo "✅ NVIDIA GPU:"
nvidia-smi --query-gpu=name,compute_cap,memory.total --format=csv,noheader

# Check CUDA
if ! command -v nvcc &> /dev/null; then
    echo "❌ CUDA toolkit not found. Install from https://developer.nvidia.com/cuda-toolkit"
    exit 1
fi
echo "✅ CUDA: $(nvcc --version | grep release)"

# Create venv
if [ ! -d "venv" ]; then
    echo ""
    echo "📦 Creating virtual environment..."
    python3 -m venv venv
fi

# Activate venv
source venv/bin/activate
echo "✅ Virtual environment activated"

# Install dependencies
echo ""
echo "📦 Installing dependencies..."
pip install --upgrade pip
pip install -r requirements.txt

echo ""
echo "✅ Setup complete!"
echo ""
echo "🚀 Next steps:"
echo "   1. Activate venv: source venv/bin/activate"
echo "   2. Copy config: cp config.env.example config.env"
echo "   3. Edit config: nano config.env"
echo "   4. Run miner: python gpu_miner_optimized.py"
echo ""
