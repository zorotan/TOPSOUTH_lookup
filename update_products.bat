@echo off
setlocal enabledelayedexpansion
cd /d "%~dp0"

set "LATEST="
for /f "delims=" %%f in ('dir /b /o-d "Item Listing*.xlsx" 2^>nul') do (
    if not defined LATEST set "LATEST=%%f"
)

if not defined LATEST (
    echo No "Item Listing*.xlsx" file found in this folder.
    echo Export a fresh Item Listing from the POS system and save it here first,
    echo then run this again.
    pause
    exit /b 1
)

echo Using: %LATEST%
echo.
py tools\build_products.py "%LATEST%"
if errorlevel 1 (
    echo.
    echo Build failed - see the error above. Nothing was published.
    pause
    exit /b 1
)

echo.
git add assets\data\products.json assets\products
git commit -m "Update product catalog from %LATEST%"
if errorlevel 1 (
    echo.
    echo Nothing changed since the last update - nothing to publish.
    pause
    exit /b 0
)

git push
echo.
echo Done. The live site will show the update in about a minute.
pause
