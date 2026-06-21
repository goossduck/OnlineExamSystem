CREATE DATABASE IF NOT EXISTS exam_system DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

USE exam_system;

-- 用户表
CREATE TABLE IF NOT EXISTS user (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    username VARCHAR(50) NOT NULL UNIQUE,
    password VARCHAR(100) NOT NULL,
    name VARCHAR(50) NOT NULL,
    phone VARCHAR(11) NOT NULL,
    email VARCHAR(50),
    role VARCHAR(20) NOT NULL,
    class_name VARCHAR(100),
    student_no VARCHAR(50),
    status INT NOT NULL DEFAULT 1,
    created_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    INDEX idx_user_role (role)
);

-- 知识点表
CREATE TABLE IF NOT EXISTS knowledge_point (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    description VARCHAR(500),
    parent_id BIGINT,
    level INT NOT NULL DEFAULT 1,
    sort_order INT NOT NULL DEFAULT 0,
    status INT NOT NULL DEFAULT 1,
    INDEX idx_kp_parent (parent_id),
    FOREIGN KEY (parent_id) REFERENCES knowledge_point(id)
);

-- 试题表
CREATE TABLE IF NOT EXISTS question (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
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
);

-- 试题选项表
CREATE TABLE IF NOT EXISTS question_option (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    question_id BIGINT NOT NULL,
    option_label VARCHAR(10) NOT NULL,
    option_content VARCHAR(500) NOT NULL,
    is_correct BOOLEAN NOT NULL DEFAULT FALSE,
    sort_order INT NOT NULL DEFAULT 0,
    INDEX idx_qo_question (question_id),
    FOREIGN KEY (question_id) REFERENCES question(id) ON DELETE CASCADE
);

-- 试题知识点关联表
CREATE TABLE IF NOT EXISTS question_knowledge (
    question_id BIGINT NOT NULL,
    knowledge_id BIGINT NOT NULL,
    PRIMARY KEY (question_id, knowledge_id),
    FOREIGN KEY (question_id) REFERENCES question(id) ON DELETE CASCADE,
    FOREIGN KEY (knowledge_id) REFERENCES knowledge_point(id) ON DELETE CASCADE
);

-- 试卷表
CREATE TABLE IF NOT EXISTS paper (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    paper_name VARCHAR(200) NOT NULL,
    duration INT NOT NULL,
    total_score DECIMAL(10,2) NOT NULL DEFAULT 0,
    start_time TIMESTAMP NOT NULL,
    end_time TIMESTAMP NOT NULL,
    create_user BIGINT NOT NULL,
    create_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    INDEX idx_paper_user (create_user)
);

-- 试卷试题关联表
CREATE TABLE IF NOT EXISTS paper_question (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    paper_id BIGINT NOT NULL,
    question_id BIGINT NOT NULL,
    question_score DECIMAL(5,2) NOT NULL,
    question_order INT NOT NULL,
    INDEX idx_pq_paper (paper_id),
    INDEX idx_pq_question (question_id),
    FOREIGN KEY (paper_id) REFERENCES paper(id) ON DELETE CASCADE,
    FOREIGN KEY (question_id) REFERENCES question(id) ON DELETE CASCADE
);

-- 考试表
CREATE TABLE IF NOT EXISTS exam (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(200) NOT NULL,
    paper_id BIGINT NOT NULL,
    start_time TIMESTAMP NOT NULL,
    end_time TIMESTAMP,
    duration INT NOT NULL,
    status VARCHAR(20) NOT NULL DEFAULT 'not_started',
    class_name VARCHAR(200),
    student_ids TEXT,
    max_attempts INT NOT NULL DEFAULT 1,
    remarks VARCHAR(500),
    created_by BIGINT,
    created_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    INDEX idx_exam_paper (paper_id),
    INDEX idx_exam_status (status),
    INDEX idx_exam_start_time (start_time),
    FOREIGN KEY (paper_id) REFERENCES paper(id) ON DELETE CASCADE
);

-- 学生答题表
CREATE TABLE IF NOT EXISTS student_answer (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    exam_id BIGINT NOT NULL,
    student_id BIGINT NOT NULL,
    question_id BIGINT NOT NULL,
    answer TEXT,
    score INT NOT NULL DEFAULT 0,
    is_correct BOOLEAN NOT NULL DEFAULT FALSE,
    answered_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    INDEX idx_sa_exam (exam_id),
    INDEX idx_sa_student (student_id),
    INDEX idx_sa_question (question_id),
    FOREIGN KEY (exam_id) REFERENCES exam(id) ON DELETE CASCADE,
    FOREIGN KEY (student_id) REFERENCES user(id) ON DELETE CASCADE,
    FOREIGN KEY (question_id) REFERENCES question(id) ON DELETE CASCADE
);

-- 成绩表
CREATE TABLE IF NOT EXISTS score (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    exam_id BIGINT NOT NULL,
    student_id BIGINT NOT NULL,
    total_score INT NOT NULL DEFAULT 0,
    single_score INT DEFAULT 0,
    multiple_score INT DEFAULT 0,
    judgment_score INT DEFAULT 0,
    fill_blank_score INT DEFAULT 0,
    correct_count INT DEFAULT 0,
    total_count INT DEFAULT 0,
    status VARCHAR(20) NOT NULL DEFAULT 'pending',
    start_time TIMESTAMP,
    submit_time TIMESTAMP,
    attempts INT DEFAULT 1,
    remarks VARCHAR(500),
    INDEX idx_score_exam (exam_id),
    INDEX idx_score_student (student_id),
    INDEX idx_score_total (total_score),
    FOREIGN KEY (exam_id) REFERENCES exam(id) ON DELETE CASCADE,
    FOREIGN KEY (student_id) REFERENCES user(id) ON DELETE CASCADE
);

-- 清空现有数据
DELETE FROM score;
DELETE FROM student_answer;
DELETE FROM exam;
DELETE FROM paper_question;
DELETE FROM paper;
DELETE FROM question_knowledge;
DELETE FROM question_option;
DELETE FROM question;
DELETE FROM knowledge_point;
DELETE FROM user;

-- 插入默认用户
INSERT INTO user (username, password, name, phone, role, class_name, student_no) VALUES 
('teacher', '123456', '张老师', '13800138001', 'teacher', NULL, NULL),
('student', '123456', '李四', '13800138002', 'student', '计算机1班', '2021001');

INSERT INTO knowledge_point (name, level) VALUES 
('Java基础', 1),
('面向对象', 1),
('数据库', 1),
('MySQL', 1);

-- 插入示例试题
INSERT INTO question (question_type, content, correct_answer, difficulty, score, subject) VALUES 
('single_choice', 'Java中，以下哪个关键字用于定义常量？', 'B', 'easy', 5, 'Java'),
('single_choice', '以下哪个不是Java的基本数据类型？', 'D', 'easy', 5, 'Java'),
('multiple_choice', '以下哪些是面向对象的特征？', 'ABC', 'medium', 10, 'Java'),
('judgment', 'Java是一种面向对象的编程语言。', 'A', 'easy', 3, 'Java'),
('fill_blank', 'Java中，main方法的返回类型是______。', 'void', 'easy', 5, 'Java');

-- 插入试题选项
INSERT INTO question_option (question_id, option_label, option_content, is_correct) VALUES 
(1, 'A', 'var', FALSE),
(1, 'B', 'final', TRUE),
(1, 'C', 'const', FALSE),
(1, 'D', 'static', FALSE),
(2, 'A', 'int', FALSE),
(2, 'B', 'boolean', FALSE),
(2, 'C', 'char', FALSE),
(2, 'D', 'String', TRUE),
(3, 'A', '封装', TRUE),
(3, 'B', '继承', TRUE),
(3, 'C', '多态', TRUE),
(3, 'D', '函数', FALSE),
(4, 'A', '正确', TRUE),
(4, 'B', '错误', FALSE);

INSERT INTO question_knowledge (question_id, knowledge_id) VALUES (1, 1), (2, 1), (3, 2), (4, 2), (5, 1);

INSERT INTO paper (title, description, subject, status, created_by) VALUES ('Java基础测试', 'Java基础知识测试试卷', 'Java', 'draft', 1);

INSERT INTO paper_question (paper_id, question_id, question_no, score) VALUES (1, 1, 1, 5), (1, 2, 2, 5), (1, 3, 3, 10), (1, 4, 4, 3), (1, 5, 5, 5);

UPDATE paper SET total_score = 28, question_count = 5 WHERE id = 1;

INSERT INTO exam (title, paper_id, start_time, duration, status, created_by) VALUES ('Java基础期中考试', 1, NOW(), 60, 'ongoing', 1);

INSERT INTO score (exam_id, student_id, total_score, status, submit_time) VALUES (1, 2, 23, 'graded', NOW());

SELECT 'Database initialized successfully!' AS message;