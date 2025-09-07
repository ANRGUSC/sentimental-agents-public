# Quick Start Guide

## Setup Options

Choose one of the following setup methods:

### Option A: Micromamba Setup (Recommended)

**Prerequisites:** Install micromamba first:
```bash
# macOS/Linux quick install
curl -Ls https://micro.mamba.pm/api/micromamba/osx-arm64/latest | tar -xvj bin/micromamba
sudo mv bin/micromamba /usr/local/bin/
```

**Setup:**
```bash
bash setup_micromamba.sh
```

This will:
- Create a Python 3.11 environment named "sentimental-agents"
- Install all required packages with a reliable dependency resolution
- Install spacy English model

**Run:**
```bash
micromamba activate sentimental-agents
python main.py
```

### Option B: Simple Setup

```bash
bash setup.sh
```

This will:
- Install micromamba locally to ~/.micromamba
- Create environment and install packages
- May encounter dependency conflicts on some systems

**Run:**
```bash
bash run_simple.sh
```

## Manual Commands (Alternative)

If you prefer manual control:

```bash
# Activate environment
export PATH="$HOME/.micromamba/bin:$PATH"
micromamba activate sentimental-agents

# Run the code
python main.py

# Or run specific scripts
python app.py
python analyze_non_bayes.py
```

## Direct Execution (No activation needed)

```bash
# Run directly without activating
~/.micromamba/bin/micromamba run -n sentimental-agents python main.py
```

## Environment Info

- **Environment name**: sentimental-agents
- **Python version**: 3.11
- **Location**: ~/.micromamba/envs/sentimental-agents
- **Packages**: Installed from requirements.txt

## Troubleshooting

If you encounter issues:

1. **Permission errors**: Make sure scripts are executable:
   ```bash
   chmod +x setup.sh run_simple.sh
   ```

2. **Environment not found**: Re-run setup:
   ```bash
   bash setup.sh
   ```

3. **Package errors**: Update packages:
   ```bash
   ~/.micromamba/bin/micromamba run -n sentimental-agents pip install -r requirements.txt --upgrade
   ```
<!-- 
```
bash setup_generic.sh
export PATH="/Users/${USER}/.micromamba/bin:$PATH"
eval "$(micromamba shell hook --shell zsh)
micromamba activate
```
 -->