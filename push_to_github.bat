@echo off
chcp 65001 >nul
title อัปโหลด zeestickerPro v3.14 ขึ้น GitHub
cd /d "%~dp0"
echo ============================================================
echo   อัปโหลด zeestickerPro v3.14 ขึ้น GitHub Repository
echo ============================================================
where git >nul 2>&1
if errorlevel 1 (
  echo [ERROR] ไม่พบโปรแกรม Git ในเครื่อง กรุณาติดตั้ง Git จาก https://git-scm.com หรืออัปโหลดผ่านหน้าเว็บ GitHub แทน
  pause
  exit /b 1
)
set /p "REPO_URL=วางลิงก์ GitHub Repository (เช่น https://github.com/username/zeestickerpro.git): "
if "%REPO_URL%"=="" (
  echo [ERROR] ยังไม่ได้ระบุลิงก์ Repository
  pause
  exit /b 1
)
git init
git add .
git commit -m "Deploy zeestickerPro v3.14"
git branch -M main
git remote remove origin >nul 2>&1
git remote add origin "%REPO_URL%"
git push -u origin main
echo.
echo เสร็จสิ้น! เปิดแท็บ Settings ^> Pages บน GitHub แล้วเลือก Branch: main / (root) เพื่อเปิดเว็บได้เลย
pause