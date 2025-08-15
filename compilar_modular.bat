@echo off
setlocal enabledelayedexpansion

REM Verificar que se hayan pasado argumentos
if "%~1"=="" (
    echo Uso: %0 archivo1.asm archivo2.asm [archivo3.asm ...]
    echo.
    echo Ejemplo: %0 main.asm funciones.asm utilidades.asm
    echo.
    echo Este script compilara todos los archivos ASM especificados
    echo y los enlazara en un ejecutable con el nombre del primer archivo.
    pause
    exit /b 1
)

echo Compilando programa modular con archivos especificados...

REM Inicializar variables
set "archivos_obj="
set "primer_archivo="
set "nombre_exe="

REM Procesar cada archivo ASM pasado como parámetro
set contador=0
for %%f in (%*) do (
    set /a contador+=1
    
    REM El primer archivo determina el nombre del ejecutable
    if !contador! equ 1 (
        set "primer_archivo=%%~nf"
        set "nombre_exe=%%~nf.exe"
    )
    
    echo Ensamblando %%f...
    nasm -f win64 "%%f" -o "%%~nf.obj"
    
    if !errorlevel! neq 0 (
        echo Error al ensamblar %%f
        pause
        exit /b 1
    )
    
    REM Agregar el archivo objeto a la lista
    set "archivos_obj=!archivos_obj! %%~nf.obj"
)

echo.
echo Ensamblado exitoso. Enlazando archivos...
echo Archivos objeto: %archivos_obj%

REM Enlazar todos los archivos objeto
gcc -m64 %archivos_obj% -o "%nombre_exe%" -lmsvcrt

if %errorlevel% neq 0 (
    echo Error al enlazar los archivos
    pause
    exit /b 1
)

echo.
echo Compilación exitosa. Ejecutable creado: %nombre_exe%
echo.
echo Archivos compilados:
for %%f in (%*) do echo   - %%f
echo.
echo Para ejecutar el programa use: %nombre_exe%
echo.

REM Preguntar si se quiere ejecutar el programa
set /p ejecutar="¿Desea ejecutar el programa ahora? (s/n): "
if /i "%ejecutar%"=="s" (
    echo.
    echo Ejecutando %nombre_exe%...
    echo.
    "%nombre_exe%"
)

pause
