# 스케줄 생성기 (Schedule Generator)

AF/KL 근무 스케줄을 자동으로 생성하는 시스템입니다.

## 시스템 구성

- **프론트엔드**: React (포트 3000)
- **백엔드**: Node.js + Express (포트 8000)
- **알고리즘**: Python + OR-Tools (포트 5000)

## 사전 준비사항

### Windows
1. [Docker Desktop for Windows](https://www.docker.com/products/docker-desktop/) 설치
2. WSL2 활성화 필요

### macOS
1. [Docker Desktop for Mac](https://www.docker.com/products/docker-desktop/) 설치

### Linux
1. Docker Engine 설치
   ```bash
   # Ubuntu 기준
   sudo apt-get update
   sudo apt-get install docker.io docker-compose
   ```

## 실행 방법

### 1. 이 폴더(schedule-generator-docker)로 이동
```bash
cd C:\01.Project\2025\schedule-generator-docker
```

### 2. Docker Compose로 모든 서버 실행
```bash
docker-compose up
```

또는 백그라운드에서 실행:
```bash
docker-compose up -d
```

### 3. 브라우저에서 접속
```
http://localhost:3000
```

### 4. 종료
```bash
docker-compose down
```

## 간편 실행 (권장)

### Windows
- **실행**: `start.bat` 더블클릭
- **종료**: `stop.bat` 더블클릭

### macOS / Linux
```bash
# 실행 (처음 한 번만 실행 권한 부여)
chmod +x start.sh stop.sh

# 실행
./start.sh

# 종료
./stop.sh
```

## 명령어 모음

### 서버 시작
```bash
# 전체 실행 (터미널에 로그 표시)
docker-compose up

# 백그라운드 실행
docker-compose up -d

# 특정 서비스만 실행
docker-compose up frontend
docker-compose up backend
docker-compose up algorithm
```

### 서버 중지
```bash
# 전체 중지
docker-compose down

# 컨테이너와 볼륨까지 삭제
docker-compose down -v
```

### 로그 확인
```bash
# 전체 로그
docker-compose logs

# 특정 서비스 로그
docker-compose logs frontend
docker-compose logs backend
docker-compose logs algorithm

# 실시간 로그 확인
docker-compose logs -f
```

### 재시작
```bash
# 전체 재시작
docker-compose restart

# 특정 서비스만 재시작
docker-compose restart backend
```

### 이미지 재빌드 (코드 변경 시)
```bash
# 전체 재빌드
docker-compose up --build

# 특정 서비스만 재빌드
docker-compose up --build frontend
```

## 문제 해결

### Docker Desktop이 실행되지 않는 경우
- Windows: WSL2가 설치되어 있는지 확인
- macOS: Rosetta 2가 설치되어 있는지 확인 (M1/M2 칩)

### 포트 충돌 오류
```bash
# 실행 중인 컨테이너 확인
docker ps

# 포트 사용 중인 프로세스 확인 (Windows)
netstat -ano | findstr :3000
netstat -ano | findstr :8000
netstat -ano | findstr :5000

# 포트 사용 중인 프로세스 확인 (Mac/Linux)
lsof -i :3000
lsof -i :8000
lsof -i :5000
```

### 이미지 빌드 실패
```bash
# 캐시 없이 재빌드
docker-compose build --no-cache

# Docker 시스템 정리
docker system prune -a
```

### 컨테이너 접속하기 (디버깅)
```bash
# 특정 컨테이너 내부 접속
docker exec -it schedule-frontend sh
docker exec -it schedule-backend sh
docker exec -it schedule-algorithm bash
```

## 프로젝트 구조

```
2025/
├── schedule-generator-docker/           # Docker 관련 폴더 (현재 위치)
│   ├── docker-compose.yml              # Docker Compose 설정
│   ├── README.md                       # 이 파일
│   ├── start.bat                       # Windows 실행 스크립트
│   ├── stop.bat                        # Windows 종료 스크립트
│   ├── start.sh                        # Mac/Linux 실행 스크립트
│   └── stop.sh                         # Mac/Linux 종료 스크립트
│
├── schdule-generator-algorithm/         # Python 알고리즘 서버
│   ├── Dockerfile
│   ├── .dockerignore
│   ├── main.py
│   ├── schedule_generator.py
│   └── requirements.txt
│
├── schedule-generator/                  # Node.js 백엔드
│   ├── Dockerfile
│   ├── .dockerignore
│   ├── app.js
│   ├── package.json
│   └── form/
│       └── schedule.xlsx
│
└── schedule-generator-front/schedule-generator/  # React 프론트엔드
    ├── Dockerfile
    ├── .dockerignore
    ├── package.json
    └── src/
        └── App.js
```

## 개발 모드

코드 수정 시 자동 반영을 원하면 볼륨 마운트를 추가하세요:

```yaml
# docker-compose.yml에 volumes 추가
services:
  frontend:
    volumes:
      - ../schedule-generator-front/schedule-generator/src:/app/src
```

## 배포

### 클라우드 배포 (옵션)
- **AWS ECS**: docker-compose.yml을 사용하여 배포 가능
- **Google Cloud Run**: 각 서비스별 배포
- **Railway**: docker-compose.yml 직접 배포 지원

## 라이선스

Private Project

## 지원

문제가 발생하면 이슈를 등록해주세요.
