#!/bin/bash
# System-compatible Micromamba Setup Script
# Works with existing micromamba installations

set -e

echo "Setting up Sentimental Agents with system micromamba..."

ENV_NAME="sentimental-agents"

# Check if micromamba is available
if ! command -v micromamba &> /dev/null; then
    echo "ERROR: micromamba not found. Please install micromamba first."
    echo "Visit: https://mamba.readthedocs.io/en/latest/installation.html"
    exit 1
fi

# Show current micromamba info
echo "Using micromamba configuration:"
micromamba info

# Remove existing environment if it exists
echo "Cleaning up any existing environment..."
micromamba env remove -n "$ENV_NAME" -y || true

# Create environment with essential packages
echo "Creating Python environment: $ENV_NAME"
micromamba create -n "$ENV_NAME" python=3.11 pip setuptools wheel -y -c conda-forge

# Verify pip installation
echo "Verifying pip installation..."
micromamba run -n "$ENV_NAME" python -m pip --version

# Upgrade pip
echo "Upgrading pip..."
micromamba run -n "$ENV_NAME" python -m pip install --upgrade pip

# Install packages in stages
echo "Installing packages in stages..."

# Stage 1: Core packages (excluding torch)
echo "  Stage 1: Core packages via conda..."
micromamba install -n "$ENV_NAME" -c conda-forge -y \
    numpy pandas matplotlib seaborn scikit-learn scipy \
    nltk transformers tokenizers huggingface_hub \
    requests beautifulsoup4 lxml

# Stage 2: PyTorch via pip
echo "  Stage 2: Installing PyTorch..."
micromamba run -n "$ENV_NAME" python -m pip install torch

# Stage 3: LangChain ecosystem
echo "  Stage 3: LangChain packages..."
micromamba run -n "$ENV_NAME" python -m pip install \
    "langchain>=0.2.0" \
    "langchain-core>=0.2.0" \
    "langchain-community>=0.2.0" \
    "langchain-openai>=0.1.0" \
    "langchain-huggingface>=0.0.3" \
    "langchain-anthropic" \
    "langsmith>=0.1.0"

# Stage 4: NLP and additional packages
echo "  Stage 4: NLP and additional packages..."
micromamba run -n "$ENV_NAME" python -m pip install \
    spacy \
    datasets \
    openai anthropic \
    dash plotly \
    sentence-transformers \
    python-dotenv \
    tqdm wandb \
    vaderSentiment \
    polyfuzz \
    python-docx pypdf pyPDF2 \
    pyyaml

# Stage 5: Download spacy model
echo "  Stage 5: Downloading spacy English model..."
micromamba run -n "$ENV_NAME" python -m spacy download en_core_web_sm

echo ""
echo "Setup complete!"
echo ""
echo "To activate the environment:"
echo "  micromamba activate $ENV_NAME"
echo ""
echo "To run your code:"
echo "  micromamba run -n $ENV_NAME python main.py"
