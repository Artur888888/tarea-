@echo off
cd /d "%~dp0"
set FLASK_HOST=0.0.0.0
python -c "import flask, flask_sqlalchemy" 2>nul || pip install -r requirements.txt
start "" /min cmd /c "timeout /t 2 /nobreak >nul & start http://127.0.0.1:5000"
python app.py
pause