CREATE DATABASE IF NOT EXISTS exam_db DEFAULT CHARACTER SET utf8 COLLATE utf8_general_ci;

USE exam_db;

CREATE TABLE IF NOT EXISTS `user` (
    `id` BIGINT AUTO_INCREMENT PRIMARY KEY,
    `username` VARCHAR(50) NOT NULL UNIQUE,
    `password` VARCHAR(100) NOT NULL,
    `role` VARCHAR(20) NOT NULL,
    `name` VARCHAR(50) NOT NULL,
    `email` VARCHAR(100) DEFAULT NULL,
    `create_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

CREATE TABLE IF NOT EXISTS `question` (
    `id` BIGINT AUTO_INCREMENT PRIMARY KEY,
    `title` TEXT NOT NULL,
    `type` INT NOT NULL,
    `option_a` VARCHAR(500) DEFAULT NULL,
    `option_b` VARCHAR(500) DEFAULT NULL,
    `option_c` VARCHAR(500) DEFAULT NULL,
    `option_d` VARCHAR(500) DEFAULT NULL,
    `answer` VARCHAR(500) NOT NULL,
    `subject` VARCHAR(50) NOT NULL,
    `knowledge` VARCHAR(100) DEFAULT NULL,
    `difficulty` VARCHAR(10) NOT NULL,
    `score` DECIMAL(5,2) NOT NULL,
    `create_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

CREATE TABLE IF NOT EXISTS `paper` (
    `id` BIGINT AUTO_INCREMENT PRIMARY KEY,
    `paper_name` VARCHAR(200) NOT NULL,
    `duration` INT NOT NULL,
    `total_score` DECIMAL(10,2) NOT NULL,
    `start_time` DATETIME NOT NULL,
    `end_time` DATETIME NOT NULL,
    `create_user` BIGINT NOT NULL,
    `create_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (`create_user`) REFERENCES `user`(`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

CREATE TABLE IF NOT EXISTS `paper_question` (
    `id` BIGINT AUTO_INCREMENT PRIMARY KEY,
    `paper_id` BIGINT NOT NULL,
    `question_id` BIGINT NOT NULL,
    `question_score` DECIMAL(5,2) NOT NULL,
    `question_order` INT NOT NULL,
    FOREIGN KEY (`paper_id`) REFERENCES `paper`(`id`),
    FOREIGN KEY (`question_id`) REFERENCES `question`(`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

CREATE TABLE IF NOT EXISTS `exam_record` (
    `id` BIGINT AUTO_INCREMENT PRIMARY KEY,
    `student_id` BIGINT NOT NULL,
    `paper_id` BIGINT NOT NULL,
    `start_time` DATETIME NOT NULL,
    `submit_time` DATETIME DEFAULT NULL,
    `score` DECIMAL(10,2) DEFAULT NULL,
    `status` VARCHAR(20) NOT NULL,
    FOREIGN KEY (`student_id`) REFERENCES `user`(`id`),
    FOREIGN KEY (`paper_id`) REFERENCES `paper`(`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

CREATE TABLE IF NOT EXISTS `answer_record` (
    `id` BIGINT AUTO_INCREMENT PRIMARY KEY,
    `exam_record_id` BIGINT NOT NULL,
    `question_id` BIGINT NOT NULL,
    `student_answer` VARCHAR(500) DEFAULT NULL,
    `correct_answer` VARCHAR(500) NOT NULL,
    `is_correct` TINYINT(1) DEFAULT NULL,
    `score` DECIMAL(5,2) DEFAULT NULL,
    FOREIGN KEY (`exam_record_id`) REFERENCES `exam_record`(`id`),
    FOREIGN KEY (`question_id`) REFERENCES `question`(`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

INSERT INTO `user` (`username`, `password`, `role`, `name`, `email`, `create_time`) VALUES
('teacher', '123456', 'teacher', 'Teacher Zhang', 'teacher@exam.com', NOW()),
('student', '123456', 'student', 'Student Li', 'student@exam.com', NOW());

INSERT INTO `question` (`title`, `type`, `option_a`, `option_b`, `option_c`, `option_d`, `answer`, `subject`, `knowledge`, `difficulty`, `score`, `create_time`) VALUES
('Which keyword is used to define a class in Java?', 1, 'class', 'function', 'method', 'define', 'A', 'Java', 'OOP Basics', 1, 2.00, NOW()),
('Which are primitive data types in Java?', 2, 'int', 'String', 'boolean', 'double', 'ACD', 'Java', 'Data Types', 1, 3.00, NOW()),
('Java is an object-oriented programming language.', 3, 'True', 'False', NULL, NULL, 'A', 'Java', 'Overview', 1, 2.00, NOW()),
('The main method name in Java is ______.', 4, NULL, NULL, NULL, NULL, 'main', 'Java', 'Basic Syntax', 1, 2.00, NOW()),
('Which is not a Java access modifier?', 1, 'public', 'private', 'protected', 'static', 'D', 'Java', 'Access Control', 2, 2.00, NOW()),
('What is the default HTTP port?', 1, '80', '8080', '3000', '3306', 'A', 'Network', 'HTTP', 1, 2.00, NOW()),
('TCP is connection-oriented.', 3, 'True', 'False', NULL, NULL, 'A', 'Network', 'Transport Layer', 1, 2.00, NOW()),
('The field used to uniquely identify records is called ______.', 4, NULL, NULL, NULL, NULL, 'primary key', 'Database', 'Basic Concepts', 1, 2.00, NOW()),
('Which are relational databases?', 2, 'MySQL', 'MongoDB', 'Oracle', 'Redis', 'AC', 'Database', 'Database Types', 2, 3.00, NOW()),
('Which CSS property sets font size?', 1, 'font-size', 'text-size', 'size', 'font', 'A', 'Frontend', 'CSS Basics', 1, 2.00, NOW());
