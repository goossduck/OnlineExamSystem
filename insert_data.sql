-- 插入示例试题
INSERT INTO exam_system.question (title, type, option_a, option_b, option_c, option_d, answer, subject, knowledge, difficulty, score) VALUES
('Java constant keyword?', 1, 'var', 'final', 'const', 'static', 'B', 'Java', 'basics', 'easy', 5),
('Not a Java primitive type?', 1, 'int', 'boolean', 'char', 'String', 'D', 'Java', 'basics', 'easy', 5),
('OOP features?', 2, 'Encapsulation', 'Inheritance', 'Polymorphism', 'Function', 'ABC', 'Java', 'OOP', 'medium', 10),
('Java is an OOP language.', 3, 'True', 'False', NULL, NULL, 'A', 'Java', 'basics', 'easy', 3),
('Java main method return type is ______.', 4, NULL, NULL, NULL, NULL, 'void', 'Java', 'basics', 'easy', 5);

-- 插入试卷
INSERT INTO exam_system.paper (paper_name, duration, total_score, start_time, end_time, create_user)
VALUES ('Java Basic Test', 60, 28, NOW(), DATE_ADD(NOW(), INTERVAL 7 DAY), 1);

-- 插入试卷试题关联
INSERT INTO exam_system.paper_question (paper_id, question_id, question_score, question_order) VALUES
(1, 1, 5, 1),
(1, 2, 5, 2),
(1, 3, 10, 3),
(1, 4, 3, 4),
(1, 5, 5, 5);

SELECT 'Data inserted!' AS status;
