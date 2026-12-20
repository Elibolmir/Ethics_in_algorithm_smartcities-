@echo off
cd /d "%~dp0"
where claude >nul 2>nul || (echo Claude Code no esta instalado. Instrucciones en LEEME.txt & pause & exit /b 1)
claude "Hola. Audita los documentos nuevos con /auditar"
