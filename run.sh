# CPU-only training script
# python3 train_new.py --dataset timestamp --batch_size 32 --lr 1e-3 --wd 1e-4 --epoch 20 --shuffle

# GPU-using training script
python3 train_new.py --dataset timestamp --batch_size 32 --lr 1e-3 --wd 1e-4 --epoch 20 --shuffle --cuda
python3 train_new.py --dataset reentrancy --batch_size 32 --lr 1e-3 --wd 1e-4 --epoch 20 --shuffle --cuda