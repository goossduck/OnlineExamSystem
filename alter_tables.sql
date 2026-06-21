-- 数据库表结构修复脚本
-- 用于修复已存在数据库中表结构与实体类不匹配的问题
-- 运行前请备份重要数据

USE exam_system;

-- ==================== 修复 paper 表 ====================
-- 检查并添加缺失的字段
SET @dbname = 'exam_system';
SET @tablename = 'paper';

-- 添加 start_time 字段（如果不存在）
SET @column_exists = (
    SELECT COUNT(*) FROM information_schema.columns
    WHERE table_schema = @dbname AND table_name = @tablename AND column_name = 'start_time'
);
SET @sql = IF(@column_exists = 0,
    'ALTER TABLE paper ADD COLUMN start_time TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP',
    'SELECT "start_time already exists" AS message'
);
PREPARE stmt FROM @sql;
EXECUTE stmt;
DEALLOCATE PREPARE stmt;

-- 添加 end_time 字段（如果不存在）
SET @column_exists = (
    SELECT COUNT(*) FROM information_schema.columns
    WHERE table_schema = @dbname AND table_name = @tablename AND column_name = 'end_time'
);
SET @sql = IF(@column_exists = 0,
    'ALTER TABLE paper ADD COLUMN end_time TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP',
    'SELECT "end_time already exists" AS message'
);
PREPARE stmt FROM @sql;
EXECUTE stmt;
DEALLOCATE PREPARE stmt;

-- 添加 total_score 字段（如果不存在）
SET @column_exists = (
    SELECT COUNT(*) FROM information_schema.columns
    WHERE table_schema = @dbname AND table_name = @tablename AND column_name = 'total_score'
);
SET @sql = IF(@column_exists = 0,
    'ALTER TABLE paper ADD COLUMN total_score DECIMAL(10,2) NOT NULL DEFAULT 0',
    'SELECT "total_score already exists" AS message'
);
PREPARE stmt FROM @sql;
EXECUTE stmt;
DEALLOCATE PREPARE stmt;

-- 添加 create_user 字段（如果不存在）
SET @column_exists = (
    SELECT COUNT(*) FROM information_schema.columns
    WHERE table_schema = @dbname AND table_name = @tablename AND column_name = 'create_user'
);
SET @sql = IF(@column_exists = 0,
    'ALTER TABLE paper ADD COLUMN create_user BIGINT NOT NULL DEFAULT 1',
    'SELECT "create_user already exists" AS message'
);
PREPARE stmt FROM @sql;
EXECUTE stmt;
DEALLOCATE PREPARE stmt;

-- 添加 create_time 字段（如果不存在）
SET @column_exists = (
    SELECT COUNT(*) FROM information_schema.columns
    WHERE table_schema = @dbname AND table_name = @tablename AND column_name = 'create_time'
);
SET @sql = IF(@column_exists = 0,
    'ALTER TABLE paper ADD COLUMN create_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP',
    'SELECT "create_time already exists" AS message'
);
PREPARE stmt FROM @sql;
EXECUTE stmt;
DEALLOCATE PREPARE stmt;

-- 删除旧字段（如果存在旧的 question_count 字段）
SET @column_exists = (
    SELECT COUNT(*) FROM information_schema.columns
    WHERE table_schema = @dbname AND table_name = @tablename AND column_name = 'question_count'
);
SET @sql = IF(@column_exists > 0,
    'ALTER TABLE paper DROP COLUMN question_count',
    'SELECT "question_count not found, skip" AS message'
);
PREPARE stmt FROM @sql;
EXECUTE stmt;
DEALLOCATE PREPARE stmt;

-- ==================== 修复 question 表 ====================
SET @tablename = 'question';

-- 检查当前question表的结构，如果是旧版本则重建
SET @old_column_exists = (
    SELECT COUNT(*) FROM information_schema.columns
    WHERE table_schema = @dbname AND table_name = @tablename AND column_name = 'question_type'
);

-- 如果存在旧字段 question_type，说明是旧表结构，需要重建
SET @sql = IF(@old_column_exists > 0,
    'ALTER TABLE question
        CHANGE COLUMN question_type type INT NOT NULL,
        CHANGE COLUMN content title TEXT NOT NULL,
        CHANGE COLUMN correct_answer answer VARCHAR(500) NOT NULL,
        ADD COLUMN option_a VARCHAR(500) AFTER type,
        ADD COLUMN option_b VARCHAR(500) AFTER option_a,
        ADD COLUMN option_c VARCHAR(500) AFTER option_b,
        ADD COLUMN option_d VARCHAR(500) AFTER option_c,
        ADD COLUMN knowledge VARCHAR(100) AFTER answer,
        ADD COLUMN score DECIMAL(5,2) NOT NULL DEFAULT 5 AFTER difficulty,
        DROP COLUMN analysis,
        DROP COLUMN status,
        DROP COLUMN created_by',
    'SELECT "question table structure OK or already fixed" AS message'
);
PREPARE stmt FROM @sql;
EXECUTE stmt;
DEALLOCATE PREPARE stmt;

-- 修改 difficulty 字段类型为 VARCHAR(10)（如果是 INT 类型）
SET @sql = 'ALTER TABLE question MODIFY COLUMN difficulty VARCHAR(10) NOT NULL';
PREPARE stmt FROM @sql;
EXECUTE stmt;
DEALLOCATE PREPARE stmt;

-- ==================== 修复 paper_question 表 ====================
SET @tablename = 'paper_question';

-- 检查并修改字段名
SET @old_column_exists = (
    SELECT COUNT(*) FROM information_schema.columns
    WHERE table_schema = @dbname AND table_name = @tablename AND column_name = 'question_no'
);
SET @sql = IF(@old_column_exists > 0,
    'ALTER TABLE paper_question CHANGE COLUMN question_no question_order INT NOT NULL',
    'SELECT "question_no not found, skip" AS message'
);
PREPARE stmt FROM @sql;
EXECUTE stmt;
DEALLOCATE PREPARE stmt;

SET @old_column_exists = (
    SELECT COUNT(*) FROM information_schema.columns
    WHERE table_schema = @dbname AND table_name = @tablename AND column_name = 'score'
);
SET @sql = IF(@old_column_exists > 0,
    'ALTER TABLE paper_question CHANGE COLUMN score question_score DECIMAL(5,2) NOT NULL',
    'SELECT "score column not found, skip" AS message'
);
PREPARE stmt FROM @sql;
EXECUTE stmt;
DEALLOCATE PREPARE stmt;

-- 如果不存在 question_score 字段，则添加
SET @column_exists = (
    SELECT COUNT(*) FROM information_schema.columns
    WHERE table_schema = @dbname AND table_name = @tablename AND column_name = 'question_score'
);
SET @sql = IF(@column_exists = 0,
    'ALTER TABLE paper_question ADD COLUMN question_score DECIMAL(5,2) NOT NULL DEFAULT 5',
    'SELECT "question_score already exists" AS message'
);
PREPARE stmt FROM @sql;
EXECUTE stmt;
DEALLOCATE PREPARE stmt;

SET @column_exists = (
    SELECT COUNT(*) FROM information_schema.columns
    WHERE table_schema = @dbname AND table_name = @tablename AND column_name = 'question_order'
);
SET @sql = IF(@column_exists = 0,
    'ALTER TABLE paper_question ADD COLUMN question_order INT NOT NULL DEFAULT 0',
    'SELECT "question_order already exists" AS message'
);
PREPARE stmt FROM @sql;
EXECUTE stmt;
DEALLOCATE PREPARE stmt;

-- ==================== 添加外键约束 ====================
-- 检查并添加 paper 表的外键
SET @fk_exists = (
    SELECT COUNT(*) FROM information_schema.table_constraints
    WHERE table_schema = @dbname AND table_name = 'paper' AND constraint_name = 'fk_paper_user'
);
SET @sql = IF(@fk_exists = 0,
    'ALTER TABLE paper ADD CONSTRAINT fk_paper_user FOREIGN KEY (create_user) REFERENCES user(id)',
    'SELECT "fk_paper_user already exists" AS message'
);
PREPARE stmt FROM @sql;
EXECUTE stmt;
DEALLOCATE PREPARE stmt;

-- 添加示例数据（如果表为空）
INSERT IGNORE INTO paper (paper_name, duration, total_score, start_time, end_time, create_user)
VALUES ('Java基础测试', 60, 100, NOW(), DATE_ADD(NOW(), INTERVAL 7 DAY), 1);

SELECT 'Database structure repair completed!' AS status;
