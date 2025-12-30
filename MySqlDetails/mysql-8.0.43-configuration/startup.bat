@echo off

SET MYSQL_SERVER_HOME=C:\Debyendu_Roy\Software\mysql-8.0.43-winx64
SET MYSQL_SERVER_BIN=%MYSQL_SERVER_HOME%\bin

echo "Starting MySQL server"
start "Server is running..." %MYSQL_SERVER_BIN%\mysqld

echo "Wait to start the server"
timeout /t 20