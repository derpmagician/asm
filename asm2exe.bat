@echo off
REM asm2exe.bat - Convierte un archivo ASM a EXE en Windows 11
REM Uso: asm2exe.bat nombre_archivo.asm

setlocal

if "%~1"=="" (
    echo Uso: asm2exe.bat nombre_archivo.asm
    exit /b 1
)

set ASMFILE=%~1
set OBJFILE=%~dpn1.obj
set EXEFILE=%~dpn1.exe

nasm -f win64 "%ASMFILE%" -o "%OBJFILE%"
if errorlevel 1 (
    echo Error al compilar con NASM.
    exit /b 1
)

gcc "%OBJFILE%" -o "%EXEFILE%" -lkernel32
if errorlevel 1 (
    echo Error al enlazar con GCC.
    exit /b 1
)

echo EXE generado: "%EXEFILE%"
endlocal
