@echo off
echo ==========================================
echo Git 초기화 및 GitHub 업로드 스크립트 starting...
echo ==========================================

:: 1. Git 초기화
echo [1/5] Git 저장소 초기화 중...
if exist .git (
    echo .git 폴더가 이미 존재합니다. 초기화를 건너뜁니다.
) else (
    git init
    if %errorlevel% neq 0 (
        echo Git 초기화 실패! Git이 설치되어 있는지 확인해주세요.
        pause
        exit /b 1
    )
    echo Git 저장소가 초기화되었습니다.
)

:: 2. 파일 추가
echo [2/5] 모든 파일을 스테이징합니다...
git add .
if %errorlevel% neq 0 (
    echo 파일 추가 실패!
    pause
    exit /b 1
)

:: 3. 커밋
echo [3/5] 초기 커밋을 생성합니다...
git commit -m "Initial commit"
:: 커밋할 게 없으면 에러가 날 수 있으므로 에러 무시 (이미 커밋된 경우 등)

:: 4. 브랜치 변경 및 리모트 추가
echo [4/5] 메인 브랜치 설정 및 원격 저장소 연결...
git branch -M main
git remote add origin https://github.com/aucu2005/hair_omakase.git
if %errorlevel% neq 0 (
    echo 리모트 origin이 이미 존재할 수 있습니다. URL을 업데이트합니다.
    git remote set-url origin https://github.com/aucu2005/hair_omakase.git
)

:: 5. 푸시
echo [5/5] GitHub에 푸시합니다...
git push -u origin main

if %errorlevel% neq 0 (
    echo.
    echo [오류] 푸시에 실패했습니다.
    echo 가능한 원인:
    echo 1. 인터넷 연결 문제
    echo 2. GitHub 권한 문제 (로그인 필요)
    echo 3. 원격 저장소가 비어있지 않음 (Pull 필요)
    echo.
    echo 다시 시도하거나 로그를 확인해주세요.
    pause
    exit /b 1
)

echo.
echo ==========================================
echo 성공적으로 완료되었습니다!
echo ==========================================
pause
