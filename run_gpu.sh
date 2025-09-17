#!/bin/bash
# GPU training script (for when CUDA is available)
source venv/bin/activate

# Check if CUDA is available
python3 -c "import torch; print(f'CUDA available: {torch.cuda.is_available()}')"

if python3 -c "import torch; exit(0 if torch.cuda.is_available() else 1)"; then
    echo "Running on GPU with CUDA"
    python3 train_new.py --dataset timestamp --batch_size 32 --lr 1e-3 --wd 1e-4 --epoch 20 --shuffle --cuda
else
    echo "CUDA not available, running on CPU"
    python3 train_new.py --dataset timestamp --batch_size 32 --lr 1e-3 --wd 1e-4 --epoch 20 --shuffle
fi