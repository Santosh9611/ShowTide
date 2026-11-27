@echo off
cd /d "%~dp0backend"
echo Starting Showtide API on http://localhost:8080 ...
mvn clean spring-boot:run
pause
