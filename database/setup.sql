CREATE DATABASE IF NOT EXISTS scm_db;
CREATE USER IF NOT EXISTS 'root'@'localhost' IDENTIFIED BY 'root';
GRANT ALL ON scm_db.* TO 'root'@'localhost';