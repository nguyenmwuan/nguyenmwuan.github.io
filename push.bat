@echo off
rem ============================================
rem  Dua sach len GitHub (sau khi da day sach vao
rem  thu muc books/ bang nut "Thu vien" trong Kai Notebook)
rem ============================================
cd /d "%~dp0"

git rev-parse --is-inside-work-tree >nul 2>&1
if errorlevel 1 (
  echo [!] Thu muc nay chua phai repo Git.
  echo     Hay xem README.md phan "Deploy len Vercel - Cach 1".
  pause
  exit /b
)

echo === Dong bo danh sach sach ===
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0sync-library.ps1"

echo === Them thay doi ===
git add -A

echo === Tao commit ===
set "MSG=Cap nhat sach %date% %time%"
git commit -m "%MSG%"
if errorlevel 1 echo ( Khong co gi moi de commit - van thu push. )

echo === Day len GitHub ===
git push
if errorlevel 1 (
  echo [!] Push that bai. Kiem tra ket noi / dang nhap GitHub / remote.
) else (
  echo [OK] Da day len GitHub. Vercel se tu deploy lai sau ~30 giay.
)
pause
