@echo off

SET MYSQL_SERVER_HOME=C:\Debyendu_Roy\Software\mysql-8.0.43-winx64
SET MYSQL_SERVER_BIN=%MYSQL_SERVER_HOME%\bin
SET MYSQL_SERVER_CONFIG=C:\Debyendu_Roy\Software\mysql-8.0.43-configuration

echo "Deleting 'data' folder from MySQL server"
RD /S "%MYSQL_SERVER_HOME%\data"

echo "Initalizing MySQL server"
%MYSQL_SERVER_BIN%\mysqld --initialize-insecure

REM echo "Starting MySQL server"
REM start "Server is running..." %MYSQL_SERVER_BIN%\mysqld
REM echo "Wait to start the server"
REM timeout /t 10

echo "Calling Startup bat"
CALL startup.bat

echo "Log in to MySQL server"
%MYSQL_SERVER_BIN%\mysql -u root < %MYSQL_SERVER_CONFIG%\config.sql

REM echo "Log in to MySQL server"
REM %MYSQL_SERVER_BIN%\mysql -u root -e "ALTER USER 'root'@'localhost' IDENTIFIED BY 'rootadmin';"

REM pause
 

rem ##################################################
rem @echo off

rem SET MYSQL_SERVER_HOME=C:\debyendulocal\installation\mysql-8.0.43-winx64
rem SET MYSQL_SERVER_BIN=%MYSQL_SERVER_HOME%\bin

rem echo "Initalizing MySQL server"
rem %MYSQL_SERVER_BIN%\mysqld --initialize --console > %MYSQL_SERVER_HOME%\log.txt 2>&1

rem echo "Starting MySQL server"
rem start "Server is running..." %MYSQL_SERVER_BIN%\mysqld

rem echo "Wait to start the server"
rem timeout /t 10

rem echo "Log in to MySQL server"
rem %MYSQL_SERVER_BIN%\mysql -u root -p

rem pause
rem ##################################################