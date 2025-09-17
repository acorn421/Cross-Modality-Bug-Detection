#!/bin/bash
# CPU-only training script
source venv/bin/activate
echo "Running on CPU (CUDA not available in this environment)"
python3 train_new.py --dataset timestamp --batch_size 32 --lr 1e-3 --wd 1e-4 --epoch 20 --shuffle