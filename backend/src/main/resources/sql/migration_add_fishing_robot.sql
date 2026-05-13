-- ============================================
-- 钓鱼机器人模块
-- ============================================

-- ----------------------------
-- 1. 诱饵球配方表 (bait_ball_recipe)
-- ----------------------------
DROP TABLE IF EXISTS `bait_ball_recipe`;
CREATE TABLE `bait_ball_recipe` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '诱饵球名称',
  `rune_crystal_cost` int NOT NULL DEFAULT 0 COMMENT '符文魔晶消耗',
  `broken_pearl_cost` int NOT NULL DEFAULT 0 COMMENT '碎珍珠消耗',
  `crustacean_cost` int NOT NULL DEFAULT 0 COMMENT '甲壳类消耗',
  `crustacean_type` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '甲壳类类型（小龙虾/小闸蟹）',
  `duration_hours` int NOT NULL DEFAULT 4 COMMENT '钓鱼耗时（小时）',
  `sort_order` int NOT NULL DEFAULT 0 COMMENT '排序权重',
  `created_at` datetime NOT NULL COMMENT '创建时间',
  `updated_at` datetime NOT NULL COMMENT '更新时间',
  `deleted` int NOT NULL DEFAULT 0 COMMENT '逻辑删除标志',
  PRIMARY KEY (`id`)
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '诱饵球配方表';

-- 预置5种配方
INSERT INTO `bait_ball_recipe` VALUES
(1, '小蚯蚓诱饵球', 5, 20, 0, NULL, 4, 1, NOW(), NOW(), 0),
(2, '大蚯蚓诱饵球', 10, 40, 0, NULL, 4, 2, NOW(), NOW(), 0),
(3, '小龙虾诱饵球', 10, 30, 600, '小龙虾', 4, 3, NOW(), NOW(), 0),
(4, '小闸蟹诱饵球', 10, 30, 600, '小闸蟹', 4, 4, NOW(), NOW(), 0),
(5, '传说诱饵球', 30, 100, 600, '混合', 4, 5, NOW(), NOW(), 0);

-- ----------------------------
-- 2. 钓鱼机器人位置表 (fishing_robot_position)
-- ----------------------------
DROP TABLE IF EXISTS `fishing_robot_position`;
CREATE TABLE `fishing_robot_position` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '位置名称',
  `sort_order` int NOT NULL DEFAULT 0 COMMENT '排序权重',
  `created_at` datetime NOT NULL COMMENT '创建时间',
  `deleted` int NOT NULL DEFAULT 0 COMMENT '逻辑删除标志',
  PRIMARY KEY (`id`)
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '钓鱼机器人位置表';

-- 示例数据
INSERT INTO `fishing_robot_position` VALUES
(1, '九曲花街-小岛残骸', 1, NOW(), 0),
(2, '夕翠湖-北部码头', 2, NOW(), 0),
(3, '落日崖-沙滩', 3, NOW(), 0);

-- ----------------------------
-- 3. 钓鱼记录表 (fishing_robot_record)
-- ----------------------------
DROP TABLE IF EXISTS `fishing_robot_record`;
CREATE TABLE `fishing_robot_record` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `user_id` bigint NOT NULL COMMENT '所属用户ID',
  `character_id` bigint NOT NULL COMMENT '关联角色ID',
  `position_id` bigint NOT NULL COMMENT '关联位置ID',
  `recipe_id` bigint NOT NULL COMMENT '诱饵球配方ID',
  `bait_ball_count` int NOT NULL COMMENT '诱饵球数量(1-6)',
  `start_time` datetime NOT NULL COMMENT '开始时间',
  `created_at` datetime NOT NULL COMMENT '创建时间',
  `deleted` int NOT NULL DEFAULT 0 COMMENT '逻辑删除标志',
  PRIMARY KEY (`id`),
  INDEX `idx_user_character`(`user_id`, `character_id`),
  INDEX `idx_user_date`(`user_id`, `start_time`)
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '钓鱼记录表';
