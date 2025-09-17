#!/bin/bash

# Exit on any error
set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

echo -e "${GREEN}Starting installation process...${NC}"

# Check if pyenv is installed
if ! command -v pyenv &> /dev/null; then
    echo -e "${RED}Error: pyenv is not installed. Please install pyenv first.${NC}"
    echo "Visit: https://github.com/pyenv/pyenv#installation"
    exit 1
fi

echo -e "${YELLOW}Checking Python 3.10 installation...${NC}"

# Install Python 3.10 if not already installed
if ! pyenv versions | grep -q "3.10"; then
    echo -e "${YELLOW}Installing Python 3.10...${NC}"
    pyenv install 3.10.12
else
    echo -e "${GREEN}Python 3.10 is already installed.${NC}"
fi

# Set local Python version to 3.10
echo -e "${YELLOW}Setting local Python version to 3.10...${NC}"
pyenv local 3.10.12

# Create virtual environment name
VENV_NAME="cross-modality-bug-detection"

echo -e "${YELLOW}Creating virtual environment: ${VENV_NAME}...${NC}"

# Remove existing virtual environment if it exists
if [ -d "$VENV_NAME" ]; then
    echo -e "${YELLOW}Removing existing virtual environment...${NC}"
    rm -rf "$VENV_NAME"
fi

# Create new virtual environment
python -m venv "$VENV_NAME"

# Activate virtual environment
echo -e "${YELLOW}Activating virtual environment...${NC}"
source "$VENV_NAME/bin/activate"

# Upgrade pip
echo -e "${YELLOW}Upgrading pip...${NC}"
pip install --upgrade pip

# Install PyTorch with CUDA 12.1 support
echo -e "${YELLOW}Installing PyTorch with CUDA 12.1 support...${NC}"
pip install torch --index-url https://download.pytorch.org/whl/cu121

# Install requirements from requirements.txt (excluding torch since we installed it separately)
echo -e "${YELLOW}Installing requirements from requirements.txt...${NC}"
# Create a temporary requirements file without torch
grep -v "^torch$" requirements.txt > temp_requirements.txt
pip install -r temp_requirements.txt
rm temp_requirements.txt

# Verify installation
echo -e "${YELLOW}Verifying PyTorch installation...${NC}"
python -c "
import torch
print(f'PyTorch version: {torch.__version__}')
print(f'CUDA available: {torch.cuda.is_available()}')
if torch.cuda.is_available():
    print(f'CUDA version: {torch.version.cuda}')
    print(f'Number of GPUs: {torch.cuda.device_count()}')
else:
    print('CUDA is not available')
"

echo -e "${GREEN}Installation completed successfully!${NC}"
echo -e "${GREEN}To activate the virtual environment, run:${NC}"
echo -e "${YELLOW}source ${VENV_NAME}/bin/activate${NC}"
echo ""
echo -e "${GREEN}To deactivate, run:${NC}"
echo -e "${YELLOW}deactivate${NC}"
