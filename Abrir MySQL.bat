@echo off
REM Inicia MySQL 8.4.0 desde la consola.
REM No cierres esta ventana mientras uses MySQL. Presiona Ctrl+C para detenerlo.
REM Ajusta las rutas si instalaste MySQL en otra carpeta.
"C:\MySQL-8.4.0\bin\mysqld.exe" --defaults-file="C:\MySQL-8.4.0\my.ini" --console
pause
