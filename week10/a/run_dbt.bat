@echo off
setlocal
cd /d "%~dp0"

set /p DBT_PASSWORD=Zadaj heslo pouzivatela postgres: 
set PGPASSWORD=%DBT_PASSWORD%

echo.
echo === 1/5 Databaza movielens_dbt ===
psql -h localhost -p 5432 -U postgres -d postgres -c "CREATE DATABASE movielens_dbt;"

echo.
echo === 2/5 Bronze vrstva (ingestion) ===
if not exist ingestion\data mkdir ingestion\data
copy /Y "..\*.csv" ingestion\data\ >nul
pushd ingestion
psql -h localhost -p 5432 -U postgres -d movielens_dbt -f 1_ingestion.sql
if errorlevel 1 goto :err
popd

echo.
echo === 3/5 Instalacia dbt ===
if not exist .venv\Scripts\dbt.exe (
  py -3 -m venv .venv
  if errorlevel 1 goto :err
  .venv\Scripts\python.exe -m pip install --upgrade pip
  .venv\Scripts\python.exe -m pip install dbt-postgres
  if errorlevel 1 goto :err
)

echo.
echo === 4/5 dbt build ===
.venv\Scripts\dbt.exe debug --profiles-dir .
if errorlevel 1 goto :err
.venv\Scripts\dbt.exe build --profiles-dir .
if errorlevel 1 goto :err

echo.
echo === 5/5 dbt docs ===
.venv\Scripts\dbt.exe docs generate --profiles-dir .
start "dbt docs" .venv\Scripts\dbt.exe docs serve --profiles-dir . --port 8080 --no-browser

echo.
echo HOTOVO. Vsetko prebehlo uspesne.
pause
exit /b 0

:err
echo.
echo CHYBA: skript sa zastavil. Pozri vypis vyssie.
pause
exit /b 1
