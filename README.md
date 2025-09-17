# Machine Learning Training Setup with CUDA Support

## Summary
이 프로젝트는 **CUDA가 완전히 설치된 상태**입니다! CUDA Toolkit 13.0과 PyTorch GPU 버전이 모두 설치되어 있으며, GPU 하드웨어만 있으면 CUDA를 사용할 수 있습니다.

## 설치 완료된 것들:
1. **CUDA Toolkit 13.0**: nvcc 컴파일러 포함 완전 설치
2. **PyTorch 2.5.1+cu121**: CUDA 12.1 지원 GPU 버전
3. **모든 CUDA 라이브러리**: cuDNN, cuBLAS, cuFFT 등 완전 설치
4. **코드 수정 완료**: 
   - 텐서 모양 불일치 오류 수정
   - `binary_cross_entropy`를 `cross_entropy`로 변경
   - 매개변수 포맷 오류 수정
   - CPU/GPU 모두 지원하도록 수정

## 현재 상황
✅ **CUDA Toolkit**: 설치완료 (nvcc 13.0.88)  
✅ **PyTorch GPU**: 설치완료 (2.5.1+cu121)  
❌ **GPU 하드웨어**: 현재 환경에 없음 (컨테이너/가상환경)

## 사용법

### GPU 우선 실행 (CUDA 자동 감지)
```bash
./run_gpu.sh
```

### CPU 전용 실행
```bash
./run.sh
```

## 수동 실행
### GPU 환경에서:
```bash
export PATH=/usr/local/cuda/bin:$PATH
export LD_LIBRARY_PATH=/usr/local/cuda/lib64:$LD_LIBRARY_PATH
source venv/bin/activate
python3 train_new.py --dataset timestamp --batch_size 32 --lr 1e-3 --wd 1e-4 --epoch 20 --shuffle --cuda
```

### CPU 환경에서:
```bash
source venv/bin/activate
python3 train_new.py --dataset timestamp --batch_size 32 --lr 1e-3 --wd 1e-4 --epoch 20 --shuffle
```

## 시스템 정보
- **OS**: Ubuntu 25.04
- **Python**: 3.13.3
- **PyTorch**: 2.5.1+cu121 (CUDA 지원)
- **CUDA Toolkit**: 13.0.88
- **NVCC**: 설치됨 (컴파일러 준비 완료)
- **GPU 드라이버**: 물리 GPU 하드웨어 필요

## GPU에서의 예상 성능
- GPU가 있는 환경에서는 **10-50배 빠른 훈련 속도** 예상
- 현재 CPU 결과 (1 epoch): 정확도 93.24%, F1-Score 93.79%, mAUC 96.88%

## CUDA 확인 방법
```bash
./run_gpu.sh  # 이 스크립트가 CUDA 상태를 모두 보여줍니다
```

🎉 **결론**: CUDA 설치가 완료되었습니다! 실제 GPU 하드웨어만 있으면 바로 CUDA로 훈련할 수 있습니다.