-- ============================================
-- 战斗复盘模块
-- ============================================

-- ----------------------------
-- 1. 错误类别表 (mistake_category)
-- ----------------------------
DROP TABLE IF EXISTS `mistake_category`;
CREATE TABLE `mistake_category` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `user_id` bigint NOT NULL COMMENT '用户ID',
  `name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '类别名称',
  `color` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL DEFAULT '#909399' COMMENT '标签颜色',
  `sort_order` int NOT NULL DEFAULT 0 COMMENT '排序权重',
  `created_at` datetime NOT NULL COMMENT '创建时间',
  `deleted` int NOT NULL DEFAULT 0 COMMENT '逻辑删除标志',
  PRIMARY KEY (`id`),
  INDEX `idx_user_id` (`user_id`)
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '错误类别表';

-- ----------------------------
-- 2. 战斗错误记录表 (combat_mistake)
-- ----------------------------
DROP TABLE IF EXISTS `combat_mistake`;
CREATE TABLE `combat_mistake` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `user_id` bigint NOT NULL COMMENT '用户ID',
  `category_id` bigint NOT NULL COMMENT '错误类别ID',
  `battle_date` date NOT NULL COMMENT '战斗日期',
  `opponent` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '对手描述（如：紫名双晕流）',
  `outcome` tinyint NOT NULL DEFAULT 0 COMMENT '结果：0=战败, 1=惨胜',
  `mistake_description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '错误描述',
  `root_cause` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '根本原因',
  `improvement_plan` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci COMMENT '改进方案',
  `status` tinyint NOT NULL DEFAULT 0 COMMENT '改进状态：0=待改进, 1=已改进待验证, 2=已验证有效',
  `lesson_learned` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci COMMENT '最终经验总结',
  `created_at` datetime NOT NULL COMMENT '创建时间',
  `updated_at` datetime NOT NULL COMMENT '更新时间',
  `deleted` int NOT NULL DEFAULT 0 COMMENT '逻辑删除标志',
  PRIMARY KEY (`id`),
  INDEX `idx_user_id` (`user_id`),
  INDEX `idx_category_id` (`category_id`),
  INDEX `idx_battle_date` (`battle_date`),
  INDEX `idx_status` (`status`)
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '战斗错误记录表';

-- ----------------------------
-- 3. 预设错误类别（默认用户ID=1，请根据实际情况修改user_id）
-- ----------------------------
INSERT INTO `mistake_category` (`user_id`, `name`, `color`, `sort_order`, `created_at`, `deleted`) VALUES
(1, '宠物管理', '#e6a23c', 1, NOW(), 0),
(1, '技能使用', '#409eff', 2, NOW(), 0),
(1, '走位拉扯', '#67c23a', 3, NOW(), 0),
(1, '心态纪律', '#f56c6c', 4, NOW(), 0),
(1, '装备配置', '#909399', 5, NOW(), 0);
