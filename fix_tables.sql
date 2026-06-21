-- 禁用外键检查，按任意顺序删除
SET FOREIGN_KEY_CHECKS = 0;

-- 删除所有多余表
DROP TABLE IF EXISTS exam_system.exam;
DROP TABLE IF EXISTS exam_system.score;
DROP TABLE IF EXISTS exam_system.student_answer;
DROP TABLE IF EXISTS exam_system.question_option;
DROP TABLE IF EXISTS exam_system.question_knowledge;
DROP TABLE IF EXISTS exam_system.knowledge_point;
DROP TABLE IF EXISTS exam_system.paper_question;
DROP TABLE IF EXISTS exam_system.paper;
DROP TABLE IF EXISTS exam_system.question;

SET FOREIGN_KEY_CHECKS = 1;

-- 重建question表
CREATE TABLE exam_system.question (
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

-- 重建paper表
CREATE TABLE exam_system.paper (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    paper_name VARCHAR(200) NOT NULL,
    duration INT NOT NULL,
    total_score DECIMAL(10,2) NOT NULL DEFAULT 0,
    start_time TIMESTAMP NOT NULL,
    end_time TIMESTAMP NOT NULL,
    create_user BIGINT NOT NULL,
    create_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    INDEX idx_paper_user (create_user),
    FOREIGN KEY (create_user) REFERENCES exam_system.user(id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- 重建paper_question表
CREATE TABLE exam_system.paper_question (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    paper_id BIGINT NOT NULL,
    question_id BIGINT NOT NULL,
    question_score DECIMAL(5,2) NOT NULL,
    question_order INT NOT NULL,
    INDEX idx_pq_paper (paper_id),
    INDEX idx_pq_question (question_id),
    FOREIGN KEY (paper_id) REFERENCES exam_system.paper(id) ON DELETE CASCADE,
    FOREIGN KEY (question_id) REFERENCES exam_system.question(id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- 插入示例试题
INSERT INTO exam_system.question (title, type, option_a, option_b, option_c, option_d, answer, subject, knowledge, difficulty, score) VALUES
('Java中，以下哪个关键字用于定义常量？', 1, 'var', 'final', 'const', 'static', 'B', 'Java', '基础语法', 'easy', 5),
('以下哪个不是Java的基本数据类型？', 1, 'int', 'boolean', 'char', 'String', 'D', 'Java', '基础语法', 'easy', 5),
('以下哪些是面向对象的特征？', 2, '封装', '继承', '多态', '函数', 'ABC', 'Java', '面向对象', 'medium', 10),
('Java是一种面向对象的编程语言。', 3, '正确', '错误', NULL, NULL, 'A', 'Java', '基础概念', 'easy', 3),
('Java中，main方法的返回类型是______。', 4, NULL, NULL, NULL, NULL, 'void', 'Java', '基础语法', 'easy', 5);

-- 插入试卷
INSERT INTO exam_system.paper (paper_name, duration, total_score, start_time, end_time, create_user)
VALUES ('Java基础测试', 60, 28, NOW(), DATE_ADD(NOW(), INTERVAL 7 DAY), 1);

-- 插入试卷试题关联
INSERT INTO exam_system.paper_question (paper_id, question_id, question_score, question_order) VALUES
(1, 1, 5, 1),
(1, 2, 5, 2),
(1, 3, 10, 3),
(1, 4, 3, 4),
(1, 5, 5, 5);

SELECT 'All tables fixed!' AS status;
