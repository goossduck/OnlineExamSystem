-- =============================================
-- 在线考试系统 - 数据库重置脚本
-- 使用方法：在MySQL命令行中执行: source reset_database.sql
-- 警告：此脚本会删除现有数据并重新创建所有表！
-- =============================================

DROP DATABASE IF EXISTS exam_system;
CREATE DATABASE exam_system DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE exam_system;

-- 用户表
CREATE TABLE user (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    password VARCHAR(100) NOT NULL,
    role VARCHAR(20) NOT NULL,
    name VARCHAR(50) NOT NULL,
    email VARCHAR(100) DEFAULT NULL,
    create_time DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- 试题表
CREATE TABLE question (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    title TEXT NOT NULL,
    type INT NOT NULL,
    option_a VARCHAR(500),
    option_b VARCHAR(500),
    option_c VARCHAR(500),
    option_d VARCHAR(500),
    answer VARCHAR(500) NOT NULL,
    subject VARCHAR(50) NOT NULL,
    knowledge VARCHAR(100),
    difficulty VARCHAR(10) NOT NULL,
    score DECIMAL(5,2) NOT NULL,
    create_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    INDEX idx_q_type (type),
    INDEX idx_q_difficulty (difficulty)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- 试卷表
CREATE TABLE paper (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    paper_name VARCHAR(200) NOT NULL,
    duration INT NOT NULL,
    total_score DECIMAL(10,2) NOT NULL DEFAULT 0,
    start_time TIMESTAMP NOT NULL,
    end_time TIMESTAMP NOT NULL,
    create_user BIGINT NOT NULL,
    create_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    INDEX idx_paper_user (create_user),
    FOREIGN KEY (create_user) REFERENCES user(id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- 试卷试题关联表
CREATE TABLE paper_question (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    paper_id BIGINT NOT NULL,
    question_id BIGINT NOT NULL,
    question_score DECIMAL(5,2) NOT NULL,
    question_order INT NOT NULL,
    INDEX idx_pq_paper (paper_id),
    INDEX idx_pq_question (question_id),
    FOREIGN KEY (paper_id) REFERENCES paper(id) ON DELETE CASCADE,
    FOREIGN KEY (question_id) REFERENCES question(id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- 考试记录表
CREATE TABLE exam_record (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    student_id BIGINT NOT NULL,
    paper_id BIGINT NOT NULL,
    start_time TIMESTAMP NOT NULL,
    submit_time TIMESTAMP,
    score DECIMAL(10,2),
    status VARCHAR(20) NOT NULL DEFAULT 'doing',
    INDEX idx_er_student (student_id),
    INDEX idx_er_paper (paper_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- 答题记录表
CREATE TABLE answer_record (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    exam_record_id BIGINT NOT NULL,
    question_id BIGINT NOT NULL,
    student_answer VARCHAR(500),
    correct_answer VARCHAR(500) NOT NULL,
    is_correct BOOLEAN,
    score DECIMAL(5,2),
    INDEX idx_ar_exam (exam_record_id),
    INDEX idx_ar_question (question_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- 插入默认用户
INSERT INTO user (username, password, name, email, role) VALUES
('teacher', '123456', '张老师', 'teacher@example.com', 'teacher'),
('student', '123456', '李四', 'student@example.com', 'student');

-- 插入示例试题
INSERT INTO question (title, type, option_a, option_b, option_c, option_d, answer, subject, knowledge, difficulty, score) VALUES
('Java中，以下哪个关键字用于定义常量？', 1, 'var', 'final', 'const', 'static', 'B', 'Java', '基础语法', 'easy', 5),
('以下哪个不是Java的基本数据类型？', 1, 'int', 'boolean', 'char', 'String', 'D', 'Java', '基础语法', 'easy', 5),
('以下哪些是面向对象的特征？', 2, '封装', '继承', '多态', '函数', 'ABC', 'Java', '面向对象', 'medium', 10),
('Java是一种面向对象的编程语言。', 3, '正确', '错误', NULL, NULL, 'A', 'Java', '基础概念', 'easy', 3),
('Java中，main方法的返回类型是______。', 4, NULL, NULL, NULL, NULL, 'void', 'Java', '基础语法', 'easy', 5);

-- 插入试卷
INSERT INTO paper (paper_name, duration, total_score, start_time, end_time, create_user)
VALUES ('Java基础测试', 60, 28, NOW(), DATE_ADD(NOW(), INTERVAL 7 DAY), 1);

-- 插入试卷试题关联
INSERT INTO paper_question (paper_id, question_id, question_score, question_order) VALUES
(1, 1, 5, 1),
(1, 2, 5, 2),
(1, 3, 10, 3),
(1, 4, 3, 4),
(1, 5, 5, 5);

-- 插入考试记录
INSERT INTO exam_record (student_id, paper_id, start_time, submit_time, score, status)
VALUES (2, 1, DATE_SUB(NOW(), INTERVAL 1 DAY), DATE_SUB(NOW(), INTERVAL 1 DAY), 23, 'done');

SELECT 'Database reset completed successfully!' AS status;
