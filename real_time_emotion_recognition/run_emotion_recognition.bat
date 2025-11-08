@echo off
chcp 65001 >nul
echo Starting Real-time Emotion Recognition...
echo.
echo The webcam window will open. Press 'q' to quit.
echo.
cd /d "%~dp0"
python main.py --fps --draw-box --emoji --log --alerts
pause

