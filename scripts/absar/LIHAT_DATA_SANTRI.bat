@echo off
title ABSAR - Status Registrasi dan Presensi Wajah Santri
for %%I in ("%~dp0..\..") do set "ROOT=%%~fI"
cd /d "%ROOT%"

echo ========================================================
echo        ABSAR - NEXT-GEN AI VISION ATTENDANCE
echo        "Satu Jepretan Kelas Tanpa Titip Absen"
echo ========================================================
echo.
echo Memuat data santri dari database presensi.db...
echo.

set PYTHON_BIN="%ROOT%\backend\.venv\Scripts\python.exe"
if not exist %PYTHON_BIN% (
    set PYTHON_BIN=python
)

call %PYTHON_BIN% "%ROOT%\tools\lihat_data.py"

echo.
echo ========================================================
echo Dashboard Visual interaktif telah dibuka di browser!
echo File Dashboard: %ROOT%\tools\DASHBOARD_SANTRI.html
echo ========================================================
echo.
pause
