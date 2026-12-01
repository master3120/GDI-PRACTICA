@echo off
chcp 65001 >nul
title Instalador de Base de Datos - VetCompras (MySQL 8.0)
cd /d "%~dp0"

echo ============================================================================
echo   INSTALADOR AUTOMATICO DE BASE DE DATOS - VETCOMPRAS (VETERINARIA HOLGUINO)
echo ============================================================================
echo.

set "MYSQL_EXE="
where mysql >nul 2>nul
if not errorlevel 1 (
    set "MYSQL_EXE=mysql"
) else (
    for /d %%D in ("C:\Program Files\MySQL\MySQL Server*") do (
        if exist "%%D\bin\mysql.exe" set "MYSQL_EXE=%%D\bin\mysql.exe"
    )
)

if "%MYSQL_EXE%"=="" (
    echo [ERROR] No se encontro mysql.exe en el sistema.
    echo Verifique que MySQL Server 8.0 este instalado en C:\Program Files\MySQL\.
    pause
    exit /b 1
)

if not exist "mysqlworkbench\01_crear_base_de_datos.sql" (
    echo [ERROR] No se encuentra la carpeta mysqlworkbench\ junto a este archivo.
    pause
    exit /b 1
)

set "DB_USER=root"
set "DB_PASS=1234"

echo Conectando a MySQL Server (localhost:3306) con usuario '%DB_USER%'...
echo.

echo [1/3] Creando estructura de base de datos (bd_veterinaria)...
"%MYSQL_EXE%" -u %DB_USER% -p%DB_PASS% --default-character-set=utf8mb4 < "mysqlworkbench\01_crear_base_de_datos.sql"
if errorlevel 1 (
    echo [ERROR] Fallo al ejecutar 01_crear_base_de_datos.sql. Verifique que el servicio MySQL este activo y que la clave sea 1234.
    pause
    exit /b 1
)

echo [2/3] Instalando 6 Triggers y 32 Procedimientos Almacenados...
"%MYSQL_EXE%" -u %DB_USER% -p%DB_PASS% --default-character-set=utf8mb4 < "mysqlworkbench\02_triggers_y_procedimientos.sql"
if errorlevel 1 (
    echo [ERROR] Fallo al ejecutar 02_triggers_y_procedimientos.sql.
    pause
    exit /b 1
)

echo [3/3] Cargando registros iniciales y datos de prueba...
"%MYSQL_EXE%" -u %DB_USER% -p%DB_PASS% --default-character-set=utf8mb4 < "mysqlworkbench\03_insertar_datos.sql"
if errorlevel 1 (
    echo [ERROR] Fallo al ejecutar 03_insertar_datos.sql.
    pause
    exit /b 1
)

echo.
echo ============================================================================
echo   [EXITO] BASE DE DATOS 'bd_veterinaria' INSTALADA CORRECTAMENTE.
echo   Ahora puede iniciar el sistema ejecutando: Ejecutar_VetCompras.bat
echo ============================================================================
echo.
pause
