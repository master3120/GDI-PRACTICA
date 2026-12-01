@echo off
title VetCompras - Veterinaria Carlos Holguino (Grupo 02)
cd /d "%~dp0SistemaVeterinaria"
echo Iniciando VetCompras...
java -cp "SistemaVeterinaria.jar;lib\mysql-connector-j-26.10.0.jar" app.MainApp
if errorlevel 1 (
    echo.
    echo [ERROR] Verifique que Java JDK/JRE 17+ este instalado y que la carpeta SistemaVeterinaria exista.
    pause
)
