@echo off
setlocal
cd /d "%~dp0"
set /p DBT_PASSWORD=Zadaj heslo pouzivatela postgres: 
set PGPASSWORD=%DBT_PASSWORD%
psql -U postgres -h localhost -c "CREATE DATABASE amazonbooks_dbt;"
pushd ingestion
psql -U postgres -h localhost -d amazonbooks_dbt -f 1_ingestion.sql
if errorlevel 1 (popd & goto err)
popd
if not exist .venv (
  py -3 -m venv .venv
  .venv\Scripts\python -m pip install dbt-postgres
)
.venv\Scripts\dbt debug --profiles-dir .
if errorlevel 1 goto err
.venv\Scripts\dbt build --profiles-dir .
if errorlevel 1 goto err
.venv\Scripts\dbt docs generate --profiles-dir .
echo Hotovo.
pause
exit /b 0
:err
echo CHYBA - pozri vypis vyssie.
pause
exit /b 1
