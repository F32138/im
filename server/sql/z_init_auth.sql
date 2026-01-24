-- 修改 root 用户认证方式为 mysql_native_password
-- 这样应用程序可以在非 SSL 连接下访问 MySQL
ALTER USER 'root'@'%' IDENTIFIED WITH mysql_native_password BY 'Ff2291123610';
ALTER USER 'root'@'localhost' IDENTIFIED WITH mysql_native_password BY 'Ff2291123610';
FLUSH PRIVILEGES;
