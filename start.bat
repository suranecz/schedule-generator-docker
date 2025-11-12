@echo off
echo ====================================
echo 스케줄 생성기 시작 중...
echo ====================================
echo.

REM Docker Desktop이 실행 중인지 확인
docker info >nul 2>&1
if errorlevel 1 (
    echo [오류] Docker Desktop이 실행되지 않았습니다.
    echo Docker Desktop을 먼저 실행해주세요.
    echo.
    pause
    exit /b 1
)

echo [1/3] Docker 컨테이너 빌드 및 시작 중...
docker-compose up -d

echo.
echo [2/3] 서버 준비 대기 중... (약 30초 소요)
timeout /t 30 /nobreak >nul

echo.
echo [3/3] 브라우저 열기...
start http://localhost:3000

echo.
echo ====================================
echo 스케줄 생성기가 실행되었습니다!
echo.
echo 브라우저 주소: http://localhost:3000
echo.
echo 종료하려면 stop.bat을 실행하세요.
echo ====================================
echo.
pause
