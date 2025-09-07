CREATE DATABASE IF NOT EXISTS seminar_db;

USE seminar_db;

CREATE TABLE IF NOT EXISTS seminar_attendance (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100),
    email VARCHAR(100),
    roll VARCHAR(20),
    college VARCHAR(100)
);