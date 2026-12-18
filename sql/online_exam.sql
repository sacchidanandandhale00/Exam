CREATE DATABASE IF NOT EXISTS online_exam;
USE online_exam;

CREATE TABLE IF NOT EXISTS admin (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL
);

CREATE TABLE IF NOT EXISTS student (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(120) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS question (
    id INT AUTO_INCREMENT PRIMARY KEY,
    que TEXT NOT NULL,
    op_a VARCHAR(500) NOT NULL,
    op_b VARCHAR(500) NOT NULL,
    op_c VARCHAR(500) NOT NULL,
    op_d VARCHAR(500) NOT NULL,
    corr_a VARCHAR(10) NOT NULL
);

CREATE TABLE IF NOT EXISTS result (
    id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT NOT NULL,
    score INT NOT NULL,
    total_questions INT NOT NULL,
    submitted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (student_id) REFERENCES student(id) ON DELETE CASCADE
);


INSERT IGNORE INTO admin (username, password) VALUES ('admin', 'admin123');

INSERT INTO question (que, op_a, op_b, op_c, op_d, corr_a)
SELECT 'Which keyword is used to inherit a class in Java?', 'implement', 'extends', 'inherits', 'super', 'B'
WHERE NOT EXISTS (SELECT 1 FROM question);

INSERT INTO question (que, op_a, op_b, op_c, op_d, corr_a)
SELECT 'Which HTTP method is idempotent and typically used to retrieve resources?', 'POST', 'GET', 'CONNECT', 'TRACE', 'B'
WHERE (SELECT COUNT(*) FROM question) < 2;

INSERT INTO question (que, op_a, op_b, op_c, op_d, corr_a)
SELECT 'Which SQL clause is used to filter grouped records?', 'WHERE', 'ORDER BY', 'HAVING', 'DISTINCT', 'C'
WHERE (SELECT COUNT(*) FROM question) < 3;
