#!/bin/bash
# GPU training script with CUDA setup
export PATH=/usr/local/cuda/bin:$PATH
export LD_LIBRARY_PATH=/usr/local/cuda/lib64:$LD_LIBRARY_PATH

source venv/bin/activate

# Check CUDA installation
echo "NVCC Version:"
nvcc --version
echo ""

# Check PyTorch CUDA support
echo "PyTorch CUDA Info:"
python3 -c "
import torch
print(f'PyTorch version: {torch.__version__}')
print(f'CUDA version: {torch.version.cuda}')
print(f'CUDA available: {torch.cuda.is_available()}')
print(f'Device count: {torch.cuda.device_count()}')
"
echo ""

if python3 -c "import torch; exit(0 if torch.cuda.is_available() else 1)"; then
    echo "Running on GPU with CUDA"
    python3 train_new.py --dataset timestamp --batch_size 32 --lr 1e-3 --wd 1e-4 --epoch 20 --shuffle --cuda
else
    echo "GPU hardware not available, running on CPU"
    python3 train_new.py --dataset timestamp --batch_size 32 --lr 1e-3 --wd 1e-4 --epoch 20 --shuffle
fi