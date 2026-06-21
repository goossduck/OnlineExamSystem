-- =============================================
-- 在线考试系统 - Paper表修复脚本
-- 用于修复缺失的字段
-- =============================================

USE exam_system;

-- 添加缺失的字段
ALTER TABLE paper 
ADD COLUMN IF NOT EXISTS start_time TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
ADD COLUMN IF NOT EXISTS end_time TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
ADD COLUMN IF NOT EXISTS total_score DECIMAL(10,2) NOT NULL DEFAULT 0,
ADD COLUMN IF NOT EXISTS create_user BIGINT NOT NULL DEFAULT 1,
ADD COLUMN IF NOT EXISTS create_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP;

-- 更新已有数据（如果表中已有记录）
UPDATE paper 
SET start_time = NOW(),
    end_time = DATE_ADD(NOW(), INTERVAL 7 DAY),
    total_score = 100,
    create_user = 1
WHERE id > 0;

-- 添加索引
ALTER TABLE paper ADD INDEX idx_paper_user (create_user);

-- 添加外键约束（如果不存在）
ALTER TABLE paper 
ADD CONSTRAINT IF NOT EXISTS fk_paper_user 
FOREIGN KEY (create_user) REFERENCES user(id);

SELECT 'Paper table fixed successfully!' AS status;