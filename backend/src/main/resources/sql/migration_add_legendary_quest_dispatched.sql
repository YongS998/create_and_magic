-- 为 legendary_quest 表添加 dispatched 字段
ALTER TABLE legendary_quest ADD COLUMN `dispatched` tinyint NOT NULL DEFAULT 0 COMMENT '是否已派遣：0=未派遣，1=已派遣';

-- 添加完成后宠物给谁的字段
ALTER TABLE legendary_quest ADD COLUMN `next_character_id` bigint NULL COMMENT '完成后宠物给谁';
