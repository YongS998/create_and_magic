-- ============================================
-- 迁移脚本：为 pet_heart 和 legendary_quest 添加角色关联
-- 执行前请备份数据库！
-- ============================================

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- 1. 从 pet_heart 和 legendary_quest 提取角色名，存入临时表
-- ----------------------------
DROP TABLE IF EXISTS `tmp_character_extract`;
CREATE TEMPORARY TABLE `tmp_character_extract` (
  `user_id` bigint NOT NULL,
  `name` varchar(100) NOT NULL,
  `account_remark` varchar(50),
  KEY `idx_user_name`(`user_id`, `name`)
) ENGINE = InnoDB;

INSERT INTO `tmp_character_extract` (`user_id`, `name`, `account_remark`)
SELECT DISTINCT user_id, character_name, account_remark
FROM `pet_heart` WHERE deleted = 0;

INSERT INTO `tmp_character_extract` (`user_id`, `name`, `account_remark`)
SELECT DISTINCT user_id, character_name, account_remark
FROM `legendary_quest` WHERE deleted = 0;

-- ----------------------------
-- 2. 新建 game_character 表
-- ----------------------------
DROP TABLE IF EXISTS `game_character`;
CREATE TABLE `game_character` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `user_id` bigint NOT NULL COMMENT '所属用户ID',
  `name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '角色名',
  `account_remark` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '账号备注（牛之心/水豚之心等）',
  `created_at` datetime NOT NULL COMMENT '创建时间',
  `updated_at` datetime NOT NULL COMMENT '更新时间',
  `deleted` int NOT NULL DEFAULT 0 COMMENT '逻辑删除标志',
  PRIMARY KEY (`id`),
  INDEX `idx_user_id`(`user_id`),
  UNIQUE INDEX `uk_user_name`(`user_id`, `name`)
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '游戏角色表';

-- ----------------------------
-- 3. 迁移角色数据到 game_character
-- ----------------------------
INSERT INTO `game_character` (`user_id`, `name`, `account_remark`, `created_at`, `updated_at`)
SELECT
  user_id,
  name,
  MAX(account_remark) AS account_remark,
  NOW(),
  NOW()
FROM `tmp_character_extract`
GROUP BY user_id, name
ON DUPLICATE KEY UPDATE `updated_at` = NOW();

-- ----------------------------
-- 4. pet_heart：先添加 character_id 列和临时 name 列（保留原 character_name 数据）
-- ----------------------------
ALTER TABLE `pet_heart`
  ADD COLUMN `character_id` bigint NOT NULL DEFAULT 0 COMMENT '关联角色ID' AFTER `user_id`,
  ADD COLUMN `name_tmp` varchar(100) AFTER `character_id`;

-- 复制 character_name 到临时列
UPDATE `pet_heart` SET name_tmp = character_name WHERE deleted = 0;

-- ----------------------------
-- 5. legendary_quest：同样先加列
-- ----------------------------
ALTER TABLE `legendary_quest`
  ADD COLUMN `character_id` bigint NOT NULL DEFAULT 0 COMMENT '关联角色ID' AFTER `user_id`,
  ADD COLUMN `name_tmp` varchar(100) AFTER `character_id`;

UPDATE `legendary_quest` SET name_tmp = character_name WHERE deleted = 0;

-- ----------------------------
-- 6. 根据 user_id + name_tmp 匹配 character_id
-- ----------------------------
UPDATE `pet_heart` p
INNER JOIN `game_character` c
  ON p.user_id = c.user_id AND p.name_tmp = c.name
SET p.character_id = c.id
WHERE p.deleted = 0 AND c.deleted = 0;

UPDATE `legendary_quest` l
INNER JOIN `game_character` c
  ON l.user_id = c.user_id AND l.name_tmp = c.name
SET l.character_id = c.id
WHERE l.deleted = 0 AND c.deleted = 0;

-- ----------------------------
-- 7. 删除原 character_name 列和临时列，重建唯一键
-- ----------------------------
ALTER TABLE `pet_heart`
  DROP COLUMN `character_name`,
  DROP COLUMN `name_tmp`,
  DROP INDEX `uk_user_char_date`,
  ADD UNIQUE INDEX `uk_user_char_date`(`user_id`, `character_id`, `date`);

ALTER TABLE `legendary_quest`
  DROP COLUMN `character_name`,
  DROP COLUMN `name_tmp`,
  ADD INDEX `idx_user_id`(`user_id`, `character_id`, `date`);

-- ----------------------------
-- 8. 清理临时表
-- ----------------------------
DROP TEMPORARY TABLE IF EXISTS `tmp_character_extract`;

SET FOREIGN_KEY_CHECKS = 1;
