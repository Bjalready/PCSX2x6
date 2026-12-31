@echo off
title PCSX2x6
color 0B

echo Ouverture du menu de selection PCSX2x6...

:: Exécute le script PCSX2x6.ps1 situé dans le même dossier que ce fichier .bat
PowerShell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0PCSX2x6.ps1"

if errorlevel 1 pause
exit /b
