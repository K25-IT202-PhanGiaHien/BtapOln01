CREATE DATABASE ClassManagementDB;
USE ClassManagementDB;

CREATE TABLE Class (
    class_id VARCHAR(10) PRIMARY KEY,
    class_name VARCHAR(100) NOT NULL
);

CREATE TABLE Student (
    student_id VARCHAR(10) PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    birth_date DATE NOT NULL,
    class_id VARCHAR(10),
    FOREIGN KEY (class_id) REFERENCES Class(class_id)
);