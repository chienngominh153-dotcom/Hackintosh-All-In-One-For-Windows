@echo off
chcp 65001 >nul
setlocal EnableDelayedExpansion
title Hackintosh All-in-One Toolkit (No-USB)

:: Kiem tra quyen Administrator
net session >nul 2>&1
if %errorlevel% neq 0 (
    echo [LOI] Vui long chay file .bat nay bang "Run as administrator".
    pause
    exit /b 1
)

:MENU
cls
echo ============================================================
echo          HACKINTOSH ALL-IN-ONE TOOLKIT (WINDOWS)
echo ============================================================
echo  [1] Xem danh sach Disk va Volume hien co
echo  [2] Format nhanh mot Volume sang FAT32 (tao phan vung boot)
echo  [3] Chep thu muc EFI vao o dia / phan vung FAT32
echo  [4] Gan ky tu o dia (Mount) cho phan vung EFI he thong
echo  [5] Thoat
echo ============================================================
set /p "CHOICE=Chon chuc nang (1-5): "

if "%CHOICE%"=="1" goto LIST_DISKS
if "%CHOICE%"=="2" goto FORMAT_FAT32
if "%CHOICE%"=="3" goto COPY_EFI
if "%CHOICE%"=="4" goto MOUNT_ESP
if "%CHOICE%"=="5" exit /b 0
goto MENU

:LIST_DISKS
cls
echo === DANH SACH O DIA VAT LY ===
echo list disk | diskpart
echo.
echo === DANH SACH VOLUME ===
echo list volume | diskpart
pause
goto MENU

:FORMAT_FAT32
cls
echo === TAO PHAN VUNG FAT32 CHO BO CAI OPENCORE ===
echo list disk | diskpart
echo.
set /p "DISK_NUM=Nhap so Disk muc tieu: "
if "%DISK_NUM%"=="" goto MENU

echo.
(
    echo select disk %DISK_NUM%
    echo list volume
    echo exit
) | diskpart

echo.
set /p "VOL_NUM=Nhap so Volume can format FAT32: "
if "%VOL_NUM%"=="" goto MENU
set /p "VOL_LABEL=Nhap nhan Volume (mac dinh OPENCORE): "
if "%VOL_LABEL%"=="" set "VOL_LABEL=OPENCORE"
set /p "DRIVE_LTR=Nhap ky tu o dia muon gan (vi du Z, de trong tu chon): "

echo.
echo [CANH BAO] Sap xoa toan bo du lieu tren Disk %DISK_NUM% - Volume %VOL_NUM%!
set /p "CONFIRM=Go YES (in hoa) de xac nhan: "
if not "%CONFIRM%"=="YES" (
    echo [HUY] Da huy thao tac.
    pause
    goto MENU
)

set "DP_FILE=%TEMP%\hack_aio_%RANDOM%.txt"
(
    echo select disk %DISK_NUM%
    echo select volume %VOL_NUM%
    echo format fs=fat32 label=%VOL_LABEL% quick
    if "%DRIVE_LTR%"=="" (
        echo assign
    ) else (
        echo assign letter=%DRIVE_LTR%
    )
    echo exit
) > "%DP_FILE%"

diskpart /s "%DP_FILE%"
del /q "%DP_FILE%" >nul 2>&1
echo.
echo [XONG] Hoan tat format FAT32.
pause
goto MENU

:COPY_EFI
cls
echo === CHEP THU MUC EFI VAO PHAN VUNG FAT32 ===
set /p "SRC_EFI=Nhap duong dan thu muc EFI nguon (vi du D:\EFI): "
set /p "DST_DRV=Nhap ky tu o dia dich (vi du Z): "

if not exist "%SRC_EFI%\" (
    echo [LOI] Khong tim thay thu muc nguon "%SRC_EFI%".
    pause
    goto MENU
)

set "DST_DRV=%DST_DRV:~0,1%"
if not exist "%DST_DRV%:\" (
    echo [LOI] O dia dich %DST_DRV%:\ khong ton tai.
    pause
    goto MENU
)

echo.
echo Dang chep "%SRC_EFI%" sang "%DST_DRV%:\EFI"...
xcopy "%SRC_EFI%" "%DST_DRV%:\EFI\" /E /I /H /Y
if %errorlevel% equ 0 (
    echo [XONG] Da chep thu muc EFI thanh cong!
) else (
    echo [LOI] Co loi xay ra khi chep EFI (ma loi %errorlevel%).
)
pause
goto MENU

:MOUNT_ESP
cls
echo === MOUNT PHAN VUNG EFI SYSTEM (ESP) ===
echo list disk | diskpart
echo.
set /p "ESP_DISK=Nhap so Disk chua phan vung EFI: "
if "%ESP_DISK%"=="" goto MENU

(
    echo select disk %ESP_DISK%
    echo list partition
    echo exit
) | diskpart

echo.
set /p "ESP_PART=Nhap so Partition EFI (thuong la Partition 1): "
set /p "ESP_LTR=Nhap ky tu o dia muon gan (vi du S): "
if "%ESP_PART%"=="" goto MENU
if "%ESP_LTR%"=="" set "ESP_LTR=S"
set "ESP_LTR=%ESP_LTR:~0,1%"

set "DP_ESP=%TEMP%\hack_esp_%RANDOM%.txt"
(
    echo select disk %ESP_DISK%
    echo select partition %ESP_PART%
    echo assign letter=%ESP_LTR%
    echo exit
) > "%DP_ESP%"

diskpart /s "%DP_ESP%"
del /q "%DP_ESP%" >nul 2>&1
echo.
echo [XONG] Da gan ky tu %ESP_LTR%: cho phan vung EFI.
pause
goto MENU
