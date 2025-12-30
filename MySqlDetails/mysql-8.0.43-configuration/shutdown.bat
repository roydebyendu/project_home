@echo off

SET MYSQL_SERVER_HOME=C:\Debyendu_Roy\Software\mysql-8.0.43-winx64
SET MYSQL_SERVER_BIN=%MYSQL_SERVER_HOME%\bin

echo "Shuting down MySQL server"
cd %MYSQL_SERVER_BIN%
mysqladmin -u root --password=rootadmin shutdown

echo "Wait to stop the server"
timeout /t 10