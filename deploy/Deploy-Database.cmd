@echo off
REM Applies the definitions in Database\ in order. Tables, then views, then programmable.
sqlcmd -S sql-svc01 -d Servicing -i Database\00-create-schema.sql
for %%%%f in (Database\Tables\*.sql) do sqlcmd -S sql-svc01 -d Servicing -i "%%%%f"
for %%%%f in (Database\Views\*.sql) do sqlcmd -S sql-svc01 -d Servicing -i "%%%%f"
for %%%%f in (Database\Procedures\*.sql) do sqlcmd -S sql-svc01 -d Servicing -i "%%%%f"
