# Machine Learning Training Setup

## Summary
This project has been configured to work with both CPU and GPU environments. Since no GPU hardware was detected in the current environment, the setup is optimized for CPU training.

## What was fixed:
1. **Environment Setup**: Created Python virtual environment with PyTorch CPU version
2. **Dependencies**: Installed PyTorch 2.8.0+cpu, scikit-learn, and other required packages
3. **Model Issues Fixed**: 
   - Fixed tensor shape mismatches in loss functions
   - Changed from `binary_cross_entropy` to `cross_entropy` for 2-class outputs
   - Fixed parameter formatting in print statements
   - Properly handle CPU-only training

## Usage

### CPU Training (Current Environment)
```bash
./run.sh
```

### GPU Training (When CUDA is available)
```bash
./run_gpu.sh
```

## Manual Commands
If you need to run manually:

### CPU Only:
```bash
source venv/bin/activate
python3 train_new.py --dataset timestamp --batch_size 32 --lr 1e-3 --wd 1e-4 --epoch 20 --shuffle
```

### With GPU (when available):
```bash
source venv/bin/activate
python3 train_new.py --dataset timestamp --batch_size 32 --lr 1e-3 --wd 1e-4 --epoch 20 --shuffle --cuda
```

## System Information
- **OS**: Ubuntu 25.04
- **Python**: 3.13.3
- **PyTorch**: 2.8.0+cpu
- **CUDA**: Not available in current environment
- **Environment**: Virtual environment located in `./venv/`

## Performance
Test results on CPU (1 epoch):
- Accuracy: 93.24%
- F1-Score: 93.79%  
- mAUC: 96.88%

The training is working successfully on CPU!