ALTER USER 'root'@'localhost' IDENTIFIED BY 'rootadmin';
FLUSH PRIVILEGES;
SELECT user, host FROM mysql.user where user='rootadmin';