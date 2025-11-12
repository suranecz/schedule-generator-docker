#!/bin/bash

echo "===================================="
echo "스케줄 생성기 시작 중..."
echo "===================================="
echo ""

# Docker가 실행 중인지 확인
if ! docker info > /dev/null 2>&1; then
    echo "[오류] Docker가 실행되지 않았습니다."
    echo "Docker Desktop을 먼저 실행해주세요."
    echo ""
    exit 1
fi

echo "[1/3] Docker 컨테이너 빌드 및 시작 중..."
docker-compose up -d

echo ""
echo "[2/3] 서버 준비 대기 중... (약 30초 소요)"
sleep 30

echo ""
echo "[3/3] 브라우저 열기..."
# macOS
if command -v open > /dev/null; then
    open http://localhost:3000
# Linux
elif command -v xdg-open > /dev/null; then
    xdg-open http://localhost:3000
fi

echo ""
echo "===================================="
echo "스케줄 생성기가 실행되었습니다!"
echo ""
echo "브라우저 주소: http://localhost:3000"
echo ""
echo "종료하려면 ./stop.sh을 실행하세요."
echo "===================================="
echo ""
