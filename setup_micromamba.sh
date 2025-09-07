#!/bin/bash
# Micromamba Environment Setup for Sentimental Agents
# Provides reliable dependency installation using micromamba

set -e

echo "Setting up Sentimental Agents with micromamba..."

ENV_NAME="sentimental-agents"

# Check if micromamba is available
if ! command -v micromamba &> /dev/null; then
    echo "ERROR: micromamba not found. Please install micromamba first."
    echo "Visit: https://mamba.readthedocs.io/en/latest/installation.html"
    echo ""
    echo "Quick install for macOS/Linux:"
    echo "  curl -Ls https://micro.mamba.pm/api/micromamba/osx-arm64/latest | tar -xvj bin/micromamba"
    echo "  sudo mv bin/micromamba /usr/local/bin/"
    exit 1
fi

echo "Using micromamba: $(which micromamba)"
echo "Current micromamba configuration:"
micromamba info

# Remove existing environment if it exists
echo "Cleaning up any existing environment..."
micromamba env remove -n "$ENV_NAME" -y 2>/dev/null || true

# Create environment with essential packages
echo "Creating Python environment: $ENV_NAME"
micromamba create -n "$ENV_NAME" python=3.11 pip setuptools wheel -y -c conda-forge

# Verify environment creation
echo "Verifying environment creation..."
micromamba env list | grep "$ENV_NAME" || {
    echo "ERROR: Failed to create environment"
    exit 1
}

# Verify pip installation
echo "Verifying pip installation..."
micromamba run -n "$ENV_NAME" python -m pip --version

# Upgrade pip to latest version
echo "Upgrading pip..."
micromamba run -n "$ENV_NAME" python -m pip install --upgrade pip

# Install packages from requirements.txt
echo "Installing packages from requirements.txt..."
if [ -f "requirements.txt" ]; then
    micromamba run -n "$ENV_NAME" python -m pip install -r requirements.txt
else
    echo "ERROR: requirements.txt not found"
    exit 1
fi

# Install spacy English model
echo "Installing spacy English model..."
micromamba run -n "$ENV_NAME" python -m spacy download en_core_web_sm

echo ""
echo "Setup complete..."
echo ""
echo "To activate the environment:"
echo "  micromamba activate $ENV_NAME"
echo ""
echo "To run your code:"
echo "  micromamba run -n $ENV_NAME python main.py"
echo ""
echo "To deactivate when done:"
echo "  micromamba deactivate"
