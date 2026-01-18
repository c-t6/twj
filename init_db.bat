@echo off
echo Executing database initialization...
mysql -u root -p123456 < inventory_system.sql
echo Database initialization completed.
pause
