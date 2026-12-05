@echo off
cd /d "%~dp0"
set /p DBT_PASSWORD=Zadaj heslo pouzivatela postgres: 
.venv\Scripts\dbt.exe docs generate --profiles-dir .
echo.
echo Dokumentacia bezi na http://localhost:8080 - okno nezatvaraj.
.venv\Scripts\dbt.exe docs serve --profiles-dir . --port 8080 --no-browser
pause
