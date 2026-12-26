@echo off
setlocal enabledelayedexpansion
cd /d "%~dp0"
title Kho Anh Gia Dinh

rem === Tu nhan dien vi tri dat thu muc "_App" nay, chia se dung
rem === o dia / thu muc cha cua no - khong can sua gi bang tay.
rem === Dung "cd .." + %%CD%% (thay vi cong thuc chuoi) de Windows
rem === tu tinh duong dan that, tranh loi tinh sai ten o dia.
cd ..
set "PARENT_DIR=%CD%"
cd /d "%~dp0"
set "YAML_PATH=%PARENT_DIR:\=/%"

echo ============================================
echo   KHO ANH GIA DINH
echo ============================================
echo.
echo Thu muc phan mem (_App) : %~dp0
echo Thu muc dang chia se     : %PARENT_DIR%
echo (Tu dong nhan dien theo vi tri dat thu muc "_App" nay)
echo.
echo Sau khi thay dong "Running at" ben duoi la da chay xong:
echo   - Tren chinh may nay: mo trinh duyet, vao http://localhost:8080
echo   - Tren dien thoai / may khac CUNG WIFI: vao http://IP-may-nay:8080
echo     (xem cach tim IP trong file HUONG_DAN.txt)
echo.
echo Dong cua so nay (hoac bam Ctrl+C) de TAT HAN server.
echo Server se TU KHOI DONG LAI neu bi dung bat thuong (vi du mat
echo ket noi HDD tam thoi) - khong can bam lai file nay.
echo ============================================
echo.

:WAIT_DRIVE
if not exist "%PARENT_DIR%\" (
    echo [Dang cho o dia] Khong tim thay "%PARENT_DIR%".
    echo Kiem tra lai day cam HDD. Se tu thu lai sau 5 giay...
    timeout /t 5 /nobreak >nul
    goto WAIT_DRIVE
)

rem === Tao lai config.yaml tu config.template.yaml, dien dung
rem === duong dan o dia hien tai vao. KHONG sua config.yaml bang
rem === tay - moi thay doi se mat sau lan chay ke tiep. Muon doi
rem === mat khau / cong / v.v, sua file config.template.yaml.
powershell -NoProfile -Command "$c = (Get-Content 'config.template.yaml' -Raw) -replace '__DRIVE_PATH__', '%YAML_PATH%'; [System.IO.File]::WriteAllText('config.yaml', $c, (New-Object System.Text.UTF8Encoding $false))"

if not exist "config.yaml" (
    echo.
    echo LOI: khong tao duoc config.yaml tu config.template.yaml.
    echo Kiem tra PowerShell co bi chan boi chinh sach cua may khong.
    pause
    goto WAIT_DRIVE
)

filebrowser.exe -c config.yaml

echo.
echo [Server da dung] Co the do mat ket noi HDD tam thoi hoac loi khac.
echo Dang tu dong khoi dong lai sau 5 giay...
echo (Dong han cua so nay NGAY BAY GIO neu ban muon TAT HAN server)
timeout /t 5 /nobreak >nul
goto WAIT_DRIVE
