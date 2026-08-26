@echo off
setlocal
title Publish jwpeck12.github.io
cd /d "%~dp0"
color 0B
echo.
echo   ============================================
echo     Publishing your site to GitHub Pages
echo   ============================================
echo.
echo   This puts two pages online at
echo     https://jwpeck12.github.io/
echo   so Google will let the personal app be published.
echo.
echo   A browser may ask you to sign in to GitHub.
echo   Your password never passes through this window.
echo.

for /r ".git" %%f in (*.lock) do del /f /q "%%f" >nul 2>nul

if not exist ".git" (
  git init >nul 2>nul
  git remote add origin https://github.com/JWPeck12/JWPeck12.github.io.git >nul 2>nul
)
git branch -M main >nul 2>nul
git add -A
git diff --cached --quiet
if errorlevel 1 (
  git -c user.name="Joshua Peck" -c user.email="bullitt012@gmail.com" commit -m "Site for Agent OS Personal"
) else (
  echo   Nothing new to publish.
)
git push -u origin main
if errorlevel 1 goto FAILED

color 0A
echo.
echo   ============================================
echo    Published. Give GitHub a minute, then check
echo      https://jwpeck12.github.io/privacy.html
echo    Then tell Claude it is live.
echo   ============================================
echo.
pause
exit /b

:FAILED
color 0C
echo.
echo   ============================================
echo    The push did not work. The reason is above.
echo    The most likely cause is that the repository
echo    JWPeck12.github.io does not exist yet on
echo    GitHub, or has a different name.
echo   ============================================
echo.
pause
