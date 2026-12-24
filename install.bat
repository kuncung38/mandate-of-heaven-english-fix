@echo off
chcp 65001 >nul
echo ========================================================
echo   Mandate of Heaven (江山北望) - Complete English Fix Mod
echo ========================================================
echo.

set "SRC_DIR=%~dp0"
if "%SRC_DIR:~-1%"=="\" set "SRC_DIR=%SRC_DIR:~0,-1%"

if exist "%SRC_DIR%\resources\app.asar" (
    cd /d "%SRC_DIR%"
) else if exist "%SRC_DIR%\..\resources\app.asar" (
    cd /d "%SRC_DIR%\.."
)

set "GAME_DIR=%CD%"
echo Installing mod to: %GAME_DIR%
echo.

if not exist "resources\app.asar" (
    echo [ERROR] Could not locate game directory.
    echo Please make sure this mod folder or files are inside your game folder:
    echo   ...\steamapps\common\江山北望\
    pause
    exit /b 1
)

if /i "%SRC_DIR%"=="%GAME_DIR%" (
    echo [INFO] Mod files were extracted directly into the game root folder.
    echo        Skipping self-copy and verifying installed files...
    echo.
    if exist "resources\app.asar" (
        echo   [OK] resources\app.asar is present.
    )
    for %%I in (0 1 2 3 4 5 6 7) do (
        if exist "chapter%%I_en.pack" (
            echo   [OK] chapter%%I_en.pack is present.
        ) else (
            echo   [WARN] chapter%%I_en.pack is missing!
        )
    )
    echo.
    echo ========================================================
    echo   Installation Verified!
    echo   Launch the game directly from Steam.
    echo   Default language will be English.
    echo ========================================================
    pause
    exit /b 0
)

echo 1. Backing up original files (if not already backed up)...
if not exist "resources\app.asar.original" (
    copy "resources\app.asar" "resources\app.asar.original" >nul
    echo   - Backed up resources\app.asar to resources\app.asar.original
)

for %%I in (0 1 2 3 4 5 6 7) do (
    if not exist "chapter%%I_en.pack.original" (
        if exist "chapter%%I_en.pack" (
            copy "chapter%%I_en.pack" "chapter%%I_en.pack.original" >nul
            echo   - Backed up chapter%%I_en.pack
        )
    )
)

echo.
echo 2. Installing patched English engine ^& native libraries...
copy /y "%SRC_DIR%\resources\app.asar" "resources\app.asar" >nul
if %errorlevel% neq 0 (
    echo [ERROR] Failed to overwrite resources\app.asar. Is the game running?
    pause
    exit /b 1
)
if exist "%SRC_DIR%\resources\app.asar.unpacked" (
    xcopy /y /e /i /q "%SRC_DIR%\resources\app.asar.unpacked" "resources\app.asar.unpacked" >nul
)
echo   [OK] resources\app.asar and native libraries installed successfully.

echo.
echo 3. Installing optimized English subtitle packs...
for %%I in (0 1 2 3 4 5 6 7) do (
    if exist "%SRC_DIR%\chapter%%I_en.pack" (
        copy /y "%SRC_DIR%\chapter%%I_en.pack" "chapter%%I_en.pack" >nul
        echo   [OK] Installed chapter%%I_en.pack
    )
)

echo.
echo ========================================================
echo   Installation Complete!
echo   Launch the game directly from Steam.
echo   Default language will be English.
echo ========================================================
pause
