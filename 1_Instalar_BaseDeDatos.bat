@echo off
title Instalador de Base de Datos - VetCompras
cd /d "%~dp0"

echo ============================================================================
echo   INSTALADOR AUTOMATICO DE BASE DE DATOS - VETCOMPRAS (VETERINARIA HOLGUINO)
echo ============================================================================
echo.

if not exist "mysqlworkbrench\01_crear_base_de_datos.sql" (
    echo [ERROR] No se encuentra la carpeta mysqlworkbrench\ junto a este archivo.
    pause
    exit /b 1
)

set "MYSQL_EXE="
where mysql >nul 2>&1
if %errorlevel%==0 (
    set "MYSQL_EXE=mysql"
) else (
    for /d %%D in ("C:\Program Files\MySQL\MySQL Server*") do (
        if exist "%%D\bin\mysql.exe" set "MYSQL_EXE=%%D\bin\mysql.exe"
    )
)

if "%MYSQL_EXE%"=="" (
    echo [ERROR] No se encontro MySQL Server instalado en el equipo.
    pause
    exit /b 1
)

set "DB_USER=root"
set "DB_PASS=1234"

echo Conectando a MySQL Server (localhost:3306) con usuario '%DB_USER%'...
echo.

echo [1/3] Creando estructura de base de datos (bd_veterinaria)...
"%MYSQL_EXE%" -u %DB_USER% -p%DB_PASS% < "mysqlworkbrench\01_crear_base_de_datos.sql"
if %errorlevel% neq 0 goto error_sql

echo [2/3] Instalando 6 Triggers y 32 Procedimientos Almacenados...
"%MYSQL_EXE%" -u %DB_USER% -p%DB_PASS% < "mysqlworkbrench\02_triggers_y_procedimientos.sql"
if %errorlevel% neq 0 goto error_sql

echo [3/3] Cargando registros iniciales y datos de prueba...
"%MYSQL_EXE%" -u %DB_USER% -p%DB_PASS% < "mysqlworkbrench\03_insertar_datos.sql"
if %errorlevel% neq 0 goto error_sql

echo.
echo ============================================================================
echo   [EXITO] BASE DE DATOS 'bd_veterinaria' INSTALADA CORRECTAMENTE.
echo   Ahora puede iniciar el sistema ejecutando: Ejecutar_VetCompras.bat
echo ============================================================================
pause
exit /b 0

:error_sql
echo.
echo [ERROR] Ocurrio un problema al ejecutar los scripts SQL.
echo Verifique que el servicio MySQL este activo y la contrasena sea correcta.
pause
exit /b 1
