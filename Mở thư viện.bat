@echo off
rem ============================================
rem  Kai Library - mo web doc sach o localhost
rem ============================================
cd /d "%~dp0"
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0sync-library.ps1" >nul 2>&1
echo Dang khoi dong Kai Library...
echo ( De cua so nay mo trong luc dung. Dong lai = tat server. )
start "Kai Library Server" cmd /c "python -m http.server 8788"
timeout /t 1 >nul
start "" "http://localhost:8788"
exit
