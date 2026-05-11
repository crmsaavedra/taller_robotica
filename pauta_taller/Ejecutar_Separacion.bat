@echo off
echo Generando presentaciones independientes para cada dia...
powershell -ExecutionPolicy Bypass -File "%~dp0separar_presentaciones.ps1"
echo Terminado.
