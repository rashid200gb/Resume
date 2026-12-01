@echo off
REM Double-click this file after editing README.md to publish your resume to GitHub.
cd /d "%~dp0"
git pull --quiet
git add -A
git diff --cached --quiet && (echo No changes to push. & pause & exit /b)
git commit -m "Update resume %date% %time%"
git push
echo.
echo Resume updated on GitHub: https://github.com/rashid200gb/Resume
pause
