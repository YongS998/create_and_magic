/*
 Navicat Premium Dump SQL

 Source Server         : root
 Source Server Type    : MySQL
 Source Server Version : 80034 (8.0.34)
 Source Host           : localhost:3306
 Source Schema         : create_and_magic

 Target Server Type    : MySQL
 Target Server Version : 80034 (8.0.34)
 File Encoding         : 65001
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for coin_record
-- ----------------------------
DROP TABLE IF EXISTS `coin_record`;
CREATE TABLE `coin_record` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `user_id` bigint NOT NULL COMMENT '用户ID',
  `date` date NOT NULL COMMENT '日期',
  `balance_change` bigint NOT NULL COMMENT '金币变化值（正数收入，负数支出）',
  `today_balance` bigint NOT NULL COMMENT '当天的总金币数',
  `created_at` datetime NOT NULL COMMENT '创建时间',
  `deleted` int NOT NULL DEFAULT 0 COMMENT '逻辑删除标志',
  PRIMARY KEY (`id`),
  INDEX `idx_user_id`(`user_id`),
  INDEX `idx_date`(`date`)
) ENGINE = InnoDB AUTO_INCREMENT = 22 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '金币记录表';

-- ----------------------------
-- Records of coin_record
-- ----------------------------
INSERT INTO `coin_record` VALUES (1, 1, '2026-03-30', 150, 6100, '2026-03-30 11:49:57', 0);
INSERT INTO `coin_record` VALUES (2, 2, '2026-03-31', 100, 0, '2026-03-31 11:03:39', 0);
INSERT INTO `coin_record` VALUES (3, 2, '2026-03-30', 110, 0, '2026-03-31 11:03:39', 0);
INSERT INTO `coin_record` VALUES (4, 2, '2026-03-29', 65, 0, '2026-03-31 11:03:39', 0);
INSERT INTO `coin_record` VALUES (5, 2, '2026-03-28', 85, 0, '2026-03-31 11:03:39', 0);
INSERT INTO `coin_record` VALUES (6, 2, '2026-03-27', 50, 0, '2026-03-31 11:03:39', 0);
INSERT INTO `coin_record` VALUES (7, 2, '2026-03-26', 90, 0, '2026-03-31 11:03:39', 0);
INSERT INTO `coin_record` VALUES (8, 2, '2026-03-25', 70, 0, '2026-03-31 11:03:39', 0);
INSERT INTO `coin_record` VALUES (10, 1, '2026-03-31', 110, 6210, '2026-03-31 13:53:44', 0);
INSERT INTO `coin_record` VALUES (11, 1, '2026-04-01', 353, 6563, '2026-04-01 21:10:52', 0);
INSERT INTO `coin_record` VALUES (12, 1, '2026-04-02', 33, 6596, '2026-04-02 23:43:09', 0);
INSERT INTO `coin_record` VALUES (13, 1, '2026-04-03', 224, 6819, '2026-04-03 17:04:53', 0);
INSERT INTO `coin_record` VALUES (14, 1, '2026-04-04', 160, 6979, '2026-04-04 23:27:25', 0);
INSERT INTO `coin_record` VALUES (15, 1, '2026-04-05', 74, 7053, '2026-04-05 23:31:24', 0);
INSERT INTO `coin_record` VALUES (16, 1, '2026-04-06', 100, 7153, '2026-04-06 23:42:35', 0);
INSERT INTO `coin_record` VALUES (17, 1, '2026-04-07', 120, 7273, '2026-04-07 23:51:55', 0);
INSERT INTO `coin_record` VALUES (18, 1, '2026-04-08', 55, 7328, '2026-04-08 23:34:38', 0);
INSERT INTO `coin_record` VALUES (19, 1, '2026-04-09', 214, 7542, '2026-04-09 11:59:24', 0);
INSERT INTO `coin_record` VALUES (20, 1, '2026-04-10', 174, 7716, '2026-04-10 23:56:49', 0);
INSERT INTO `coin_record` VALUES (21, 1, '2026-04-11', 76, 7792, '2026-04-11 23:32:21', 0);

-- ----------------------------
-- Table structure for furnace_category
-- ----------------------------
DROP TABLE IF EXISTS `furnace_category`;
CREATE TABLE `furnace_category` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '分类名称',
  `sort_order` int NOT NULL DEFAULT 0 COMMENT '排序权重',
  `created_at` datetime NOT NULL COMMENT '创建时间',
  `updated_at` datetime NOT NULL COMMENT '更新时间',
  `deleted` int NOT NULL DEFAULT 0 COMMENT '逻辑删除标志',
  PRIMARY KEY (`id`)
) ENGINE = InnoDB AUTO_INCREMENT = 4 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '熔炉分类表';

INSERT INTO `furnace_category` VALUES (1, '魔法熔炉', 1, '2026-03-30 22:38:07', '2026-03-30 22:38:07', 0);
INSERT INTO `furnace_category` VALUES (2, '熔炉', 0, '2026-03-30 22:38:30', '2026-03-30 22:38:30', 0);
INSERT INTO `furnace_category` VALUES (3, '采集工厂', 2, '2026-03-30 22:38:42', '2026-03-30 22:38:42', 0);

-- ----------------------------
-- Table structure for furnace_record
-- ----------------------------
DROP TABLE IF EXISTS `furnace_record`;
CREATE TABLE `furnace_record` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `category_id` bigint NOT NULL COMMENT '关联熔炉分类ID',
  `smelt_material` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '熔炼材料名称',
  `fuel_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '燃料名称',
  `fuel_count` int NOT NULL DEFAULT 0 COMMENT '熔炼一组所需燃料数量',
  `remark` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '备注',
  `created_at` datetime NOT NULL COMMENT '创建时间',
  `updated_at` datetime NOT NULL COMMENT '更新时间',
  `deleted` int NOT NULL DEFAULT 0 COMMENT '逻辑删除标志',
  PRIMARY KEY (`id`),
  INDEX `idx_category_id`(`category_id`)
) ENGINE = InnoDB AUTO_INCREMENT = 13 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '熔炉时间管理表';

INSERT INTO `furnace_record` VALUES (1, 2, '铁矿', '木材', 84, '', '2026-03-30 22:39:34', '2026-03-30 22:39:34', 0);
INSERT INTO `furnace_record` VALUES (2, 2, '银矿', '木材', 84, '', '2026-03-30 22:39:49', '2026-03-30 22:39:49', 0);
INSERT INTO `furnace_record` VALUES (3, 2, '金矿', '木材', 125, '', '2026-03-30 22:40:02', '2026-03-30 22:40:02', 0);
INSERT INTO `furnace_record` VALUES (4, 1, '深海钢锭', '木材', 125, '', '2026-03-30 22:40:26', '2026-03-30 22:40:26', 0);
INSERT INTO `furnace_record` VALUES (5, 1, '瓦雷亚石', '木材', 146, '', '2026-03-30 22:40:45', '2026-03-30 22:40:45', 0);
INSERT INTO `furnace_record` VALUES (6, 3, '木材', '魔晶', 484, '', '2026-03-30 22:41:23', '2026-03-30 22:41:23', 0);
INSERT INTO `furnace_record` VALUES (7, 3, '石头', '魔晶', 677, '', '2026-03-30 22:41:46', '2026-03-30 22:41:46', 0);
INSERT INTO `furnace_record` VALUES (8, 3, '树脂', '魔晶', 6768, '', '2026-03-30 22:42:08', '2026-03-30 22:42:08', 0);
INSERT INTO `furnace_record` VALUES (9, 3, '沙子', '魔晶', 3223, '', '2026-03-30 22:42:27', '2026-03-30 22:42:27', 0);
INSERT INTO `furnace_record` VALUES (10, 3, '粘土', '魔晶', 3223, '', '2026-03-30 22:43:02', '2026-03-30 22:43:02', 0);
INSERT INTO `furnace_record` VALUES (11, 1, '水晶矿', '木材', 84, '', '2026-04-05 08:53:20', '2026-04-05 08:53:20', 0);
INSERT INTO `furnace_record` VALUES (12, 1, '黑曜石矿', '木材', 125, '', '2026-04-05 08:53:32', '2026-04-05 08:53:32', 0);

-- ----------------------------
-- Table structure for game_character
-- ----------------------------
DROP TABLE IF EXISTS `game_character`;
CREATE TABLE `game_character` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `user_id` bigint NOT NULL COMMENT '所属用户ID',
  `name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '角色名',
  `created_at` datetime NOT NULL COMMENT '创建时间',
  `updated_at` datetime NOT NULL COMMENT '更新时间',
  `deleted` int NOT NULL DEFAULT 0 COMMENT '逻辑删除标志',
  PRIMARY KEY (`id`),
  INDEX `idx_user_id`(`user_id`),
  UNIQUE INDEX `uk_user_name`(`user_id`, `name`)
) ENGINE = InnoDB AUTO_INCREMENT = 19 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '游戏角色表';

-- 用户1的角色
INSERT INTO `game_character` VALUES (1, 1, '终有结果', '2026-04-12 00:00:00', '2026-04-12 00:00:00', 0);
INSERT INTO `game_character` VALUES (2, 1, '终有结果2', '2026-04-12 00:00:00', '2026-04-12 00:00:00', 0);
INSERT INTO `game_character` VALUES (3, 1, '终有结果3', '2026-04-12 00:00:00', '2026-04-12 00:00:00', 0);
INSERT INTO `game_character` VALUES (4, 1, '终有结果4', '2026-04-12 00:00:00', '2026-04-12 00:00:00', 0);
INSERT INTO `game_character` VALUES (5, 1, '终有结果5', '2026-04-12 00:00:00', '2026-04-12 00:00:00', 0);
INSERT INTO `game_character` VALUES (6, 1, '终有结果6', '2026-04-12 00:00:00', '2026-04-12 00:00:00', 0);
INSERT INTO `game_character` VALUES (7, 1, '迷路的小鹿', '2026-04-12 00:00:00', '2026-04-12 00:00:00', 0);
INSERT INTO `game_character` VALUES (8, 1, '迷路的小鹿2', '2026-04-12 00:00:00', '2026-04-12 00:00:00', 0);
INSERT INTO `game_character` VALUES (9, 1, '迷路的小鹿3', '2026-04-12 00:00:00', '2026-04-12 00:00:00', 0);
INSERT INTO `game_character` VALUES (10, 1, '迷路的小鹿4', '2026-04-12 00:00:00', '2026-04-12 00:00:00', 0);
INSERT INTO `game_character` VALUES (11, 1, '迷路的小鹿5', '2026-04-12 00:00:00', '2026-04-12 00:00:00', 0);
INSERT INTO `game_character` VALUES (12, 1, '迷路的小鹿6', '2026-04-12 00:00:00', '2026-04-12 00:00:00', 0);
INSERT INTO `game_character` VALUES (13, 1, '你纯哥1', '2026-04-12 00:00:00', '2026-04-12 00:00:00', 0);
INSERT INTO `game_character` VALUES (14, 1, '你纯哥2', '2026-04-12 00:00:00', '2026-04-12 00:00:00', 0);
INSERT INTO `game_character` VALUES (15, 1, '你纯哥3', '2026-04-12 00:00:00', '2026-04-12 00:00:00', 0);
INSERT INTO `game_character` VALUES (16, 1, '你纯哥4', '2026-04-12 00:00:00', '2026-04-12 00:00:00', 0);
INSERT INTO `game_character` VALUES (17, 1, '小纯5', '2026-04-12 00:00:00', '2026-04-12 00:00:00', 0);
INSERT INTO `game_character` VALUES (18, 1, '小纯6', '2026-04-12 00:00:00', '2026-04-12 00:00:00', 0);
INSERT INTO `game_character` VALUES (19, 1, '小纯7', '2026-04-12 00:00:00', '2026-04-12 00:00:00', 0);
INSERT INTO `game_character` VALUES (20, 1, '小纯8', '2026-04-12 00:00:00', '2026-04-12 00:00:00', 0);
INSERT INTO `game_character` VALUES (21, 1, '小纯9', '2026-04-12 00:00:00', '2026-04-12 00:00:00', 0);
INSERT INTO `game_character` VALUES (22, 1, '度半问旋', '2026-04-12 00:00:00', '2026-04-12 00:00:00', 0);
INSERT INTO `game_character` VALUES (23, 1, '寻桃痴安', '2026-04-12 00:00:00', '2026-04-12 00:00:00', 0);
INSERT INTO `game_character` VALUES (24, 1, '沉眠之海', '2026-04-12 00:00:00', '2026-04-12 00:00:00', 0);
-- 用户2的角色
INSERT INTO `game_character` VALUES (25, 2, '终有结果', '2026-04-12 00:00:00', '2026-04-12 00:00:00', 0);
INSERT INTO `game_character` VALUES (26, 2, '终有结果2', '2026-04-12 00:00:00', '2026-04-12 00:00:00', 0);
INSERT INTO `game_character` VALUES (27, 2, '终有结果4', '2026-04-12 00:00:00', '2026-04-12 00:00:00', 0);
INSERT INTO `game_character` VALUES (28, 2, '迷路的小鹿', '2026-04-12 00:00:00', '2026-04-12 00:00:00', 0);
INSERT INTO `game_character` VALUES (29, 2, '迷路的小鹿2', '2026-04-12 00:00:00', '2026-04-12 00:00:00', 0);
INSERT INTO `game_character` VALUES (30, 2, '小纯5', '2026-04-12 00:00:00', '2026-04-12 00:00:00', 0);
INSERT INTO `game_character` VALUES (31, 2, '小纯6', '2026-04-12 00:00:00', '2026-04-12 00:00:00', 0);
INSERT INTO `game_character` VALUES (32, 2, '小纯7', '2026-04-12 00:00:00', '2026-04-12 00:00:00', 0);
INSERT INTO `game_character` VALUES (33, 2, '沉眠之海', '2026-04-12 00:00:00', '2026-04-12 00:00:00', 0);

-- ----------------------------
-- Table structure for game_goal
-- ----------------------------
DROP TABLE IF EXISTS `game_goal`;
CREATE TABLE `game_goal` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `user_id` bigint NOT NULL COMMENT '用户ID',
  `goal_type` tinyint NOT NULL COMMENT '目标类型：1=开礼盒，2=攒物资',
  `goal_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '目标名称',
  `target_item` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '目标物品',
  `opened_count` int NOT NULL DEFAULT 0 COMMENT '已开礼盒数（开礼盒类型）',
  `pity_count` int NOT NULL DEFAULT 0 COMMENT '保底礼盒数（开礼盒类型）',
  `cost_per_box` int NOT NULL DEFAULT 0 COMMENT '每个礼盒所需金币（开礼盒类型）',
  `total_pity_coins` int NOT NULL DEFAULT 0 COMMENT '保底总金币数（开礼盒类型）',
  `current_coins` int NOT NULL DEFAULT 0 COMMENT '当前已有金币（开礼盒类型）',
  `is_lucky` tinyint NOT NULL DEFAULT 0 COMMENT '是否欧皇：0=否，1=是（开礼盒类型）',
  `target_amount` int NOT NULL DEFAULT 0 COMMENT '目标数量（攒物资类型）',
  `current_amount` int NOT NULL DEFAULT 0 COMMENT '当前已有数量（攒物资类型）',
  `unit_price` int NOT NULL DEFAULT 0 COMMENT '物资单价金币（攒物资类型）',
  `is_pinned` tinyint NOT NULL DEFAULT 0 COMMENT '是否置顶：0=否，1=是',
  `status` tinyint NOT NULL DEFAULT 0 COMMENT '状态：0=进行中，1=已完成，2=已放弃',
  `created_at` datetime NOT NULL COMMENT '创建时间',
  `updated_at` datetime NOT NULL COMMENT '更新时间',
  `deleted` int NOT NULL DEFAULT 0 COMMENT '逻辑删除标志',
  PRIMARY KEY (`id`),
  INDEX `idx_user_id`(`user_id`),
  INDEX `idx_is_pinned`(`user_id`, `is_pinned`)
) ENGINE = InnoDB AUTO_INCREMENT = 4 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '游戏目标表';

INSERT INTO `game_goal` VALUES (2, 1, 1, '寒月大剑与双斧皮肤', '寒月武器皮肤礼盒', 430, 730, 34, 24820, 6596, 0, 0, 0, 0, 1, 0, '2026-03-30 13:24:44', '2026-03-30 13:24:44', 0);
INSERT INTO `game_goal` VALUES (3, 2, 1, '获取一整套圣诞套装', '圣诞礼盒', 100, 300, 20, 6000, 100, 0, 0, 0, 0, 1, 0, '2026-03-31 11:45:06', '2026-03-31 11:45:06', 0);

-- ----------------------------
-- Table structure for legendary_quest
-- ----------------------------
DROP TABLE IF EXISTS `legendary_quest`;
CREATE TABLE `legendary_quest` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `user_id` bigint NOT NULL COMMENT '用户ID',
  `character_id` bigint NOT NULL DEFAULT 0 COMMENT '关联角色ID',
  `date` date NOT NULL COMMENT '日期',
  `quest_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '任务名称',
  `account_remark` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '账号备注',
  `dispatched` tinyint NOT NULL DEFAULT 0 COMMENT '是否已派遣：0=未派遣，1=已派遣',
  `next_character_id` bigint NULL COMMENT '完成后宠物给谁',
  `created_at` datetime NOT NULL COMMENT '创建时间',
  `deleted` int NOT NULL DEFAULT 0 COMMENT '逻辑删除标志',
  PRIMARY KEY (`id`),
  INDEX `idx_user_id`(`user_id`, `character_id`, `date`)
) ENGINE = InnoDB AUTO_INCREMENT = 21 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '传说任务表';

-- legendary_quest 数据（character_id 映射：终有结果6=6, 迷路的小鹿6=12, 小纯7=19, 小纯9=21, 终有结果3=3, 寻桃痴安=23, 小纯5=17, 小纯8=20, 终有结果4=4, 沉眠之海=24, 迷路的小鹿2=8, 小纯8=20, 你纯哥3=15, 火龙草对应角色待补充）
INSERT INTO `legendary_quest` VALUES (1, 1, 6, '2026-04-01', '寒月木', '牛之心', '2026-04-01 12:09:01', 1);
INSERT INTO `legendary_quest` VALUES (2, 1, 6, '2026-04-01', '冰龙草', '牛之心', '2026-04-01 12:09:15', 0);
INSERT INTO `legendary_quest` VALUES (3, 1, 12, '2026-04-01', '寒月木', '牛之心', '2026-04-01 12:18:12', 0);
INSERT INTO `legendary_quest` VALUES (4, 1, 19, '2026-04-02', '寒月木', '牛之心', '2026-04-02 11:50:25', 0);
INSERT INTO `legendary_quest` VALUES (5, 1, 21, '2026-04-02', '夕阳花', '牛之心', '2026-04-02 11:54:07', 0);
INSERT INTO `legendary_quest` VALUES (6, 1, 15, '2026-04-02', '寒月木', '牛之心', '2026-04-02 12:02:52', 0);
INSERT INTO `legendary_quest` VALUES (7, 1, 9, '2026-04-03', '寒月木', '牛之心', '2026-04-03 11:24:49', 0);
INSERT INTO `legendary_quest` VALUES (8, 1, 20, '2026-04-03', '夕阳花', '牛之心', '2026-04-03 11:35:02', 0);
INSERT INTO `legendary_quest` VALUES (9, 1, 3, '2026-04-05', '寒月木', '牛之心', '2026-04-05 11:08:49', 0);
INSERT INTO `legendary_quest` VALUES (10, 1, 23, '2026-04-05', '寒月木', '牛之心', '2026-04-05 11:32:18', 0);
INSERT INTO `legendary_quest` VALUES (11, 1, 17, '2026-04-06', '火龙草', '牛之心', '2026-04-06 11:46:57', 0);
INSERT INTO `legendary_quest` VALUES (12, 1, 19, '2026-04-07', '寒月木', '牛之心', '2026-04-07 11:17:43', 0);
INSERT INTO `legendary_quest` VALUES (13, 1, 20, '2026-04-07', '冰龙草', '牛之心', '2026-04-07 11:18:56', 0);
INSERT INTO `legendary_quest` VALUES (14, 1, 4, '2026-04-08', '火龙草', '牛之心', '2026-04-08 11:26:47', 0);
INSERT INTO `legendary_quest` VALUES (15, 1, 20, '2026-04-08', '寒月木', '牛之心', '2026-04-08 11:41:16', 0);
INSERT INTO `legendary_quest` VALUES (16, 1, 3, '2026-04-09', '寒月木', '牛之心', '2026-04-09 11:13:01', 0);
INSERT INTO `legendary_quest` VALUES (17, 1, 24, '2026-04-09', '寒月木', '水豚之心', '2026-04-09 11:13:07', 0);
INSERT INTO `legendary_quest` VALUES (18, 1, 8, '2026-04-09', '寒月木', '牛之心', '2026-04-09 11:23:04', 0);
INSERT INTO `legendary_quest` VALUES (19, 1, 20, '2026-04-11', '火龙草', '牛之心', '2026-04-11 11:45:57', 0);
INSERT INTO `legendary_quest` VALUES (20, 1, 12, '2026-04-12', '冰龙草', '牛之心', '2026-04-12 11:47:56', 0);

-- ----------------------------
-- Table structure for pet_heart
-- ----------------------------
DROP TABLE IF EXISTS `pet_heart`;
CREATE TABLE `pet_heart` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `user_id` bigint NOT NULL COMMENT '用户ID',
  `character_id` bigint NOT NULL DEFAULT 0 COMMENT '关联角色ID',
  `date` date NOT NULL COMMENT '日期',
  `count` int NOT NULL DEFAULT 1 COMMENT '获得宠物之心次数',
  `account_remark` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '账号备注',
  `created_at` datetime NOT NULL COMMENT '创建时间',
  `deleted` int NOT NULL DEFAULT 0 COMMENT '逻辑删除标志',
  PRIMARY KEY (`id`),
  UNIQUE INDEX `uk_user_char_date`(`user_id`, `character_id`, `date`),
  INDEX `idx_user_id`(`user_id`),
  INDEX `idx_date`(`date`)
) ENGINE = InnoDB AUTO_INCREMENT = 240 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '宠物之心记录表';

-- pet_heart 数据（部分示例，按 date 分组合并，character_id 对应角色ID）
-- 用户1的宠物之心数据
INSERT INTO `pet_heart` VALUES (1, 1, 4, '2026-03-30', 1, '牛之心', '2026-03-30 23:21:49', 0);
INSERT INTO `pet_heart` VALUES (2, 1, 6, '2026-03-30', 1, '牛之心', '2026-03-30 23:24:27', 0);
INSERT INTO `pet_heart` VALUES (5, 1, 8, '2026-03-30', 1, '牛之心', '2026-03-30 23:27:56', 0);
INSERT INTO `pet_heart` VALUES (6, 1, 9, '2026-03-30', 1, '牛之心', '2026-03-30 23:28:52', 0);
INSERT INTO `pet_heart` VALUES (7, 1, 10, '2026-03-30', 1, '牛之心', '2026-03-30 23:30:18', 0);
INSERT INTO `pet_heart` VALUES (8, 1, 13, '2026-03-30', 1, '牛之心', '2026-03-30 23:33:17', 0);
INSERT INTO `pet_heart` VALUES (9, 1, 19, '2026-03-30', 1, '牛之心', '2026-03-30 23:35:51', 0);
INSERT INTO `pet_heart` VALUES (10, 1, 22, '2026-03-30', 1, '牛之心', '2026-03-30 23:42:19', 0);
INSERT INTO `pet_heart` VALUES (11, 1, 23, '2026-03-30', 1, '牛之心', '2026-03-30 23:43:45', 0);
INSERT INTO `pet_heart` VALUES (12, 1, 24, '2026-03-30', 1, '水豚之心', '2026-03-30 23:47:20', 0);
-- 用户2的宠物之心数据（2026-03-31）
INSERT INTO `pet_heart` VALUES (13, 2, 26, '2026-03-31', 1, '牛之心', '2026-03-31 15:12:22', 0);
INSERT INTO `pet_heart` VALUES (14, 2, 27, '2026-03-31', 1, '牛之心', '2026-03-31 15:12:22', 0);
INSERT INTO `pet_heart` VALUES (15, 2, 28, '2026-03-31', 1, '牛之心', '2026-03-31 15:12:22', 0);
INSERT INTO `pet_heart` VALUES (16, 2, 29, '2026-03-31', 1, '牛之心', '2026-03-31 15:12:22', 0);
INSERT INTO `pet_heart` VALUES (17, 2, 32, '2026-03-31', 1, '牛之心', '2026-03-31 15:12:22', 0);
INSERT INTO `pet_heart` VALUES (18, 2, 31, '2026-03-31', 1, '牛之心', '2026-03-31 15:12:22', 0);
INSERT INTO `pet_heart` VALUES (19, 2, 30, '2026-03-31', 1, '牛之心', '2026-03-31 15:12:22', 0);
-- 用户1后续宠物之心（合并同日期同角色）
INSERT INTO `pet_heart` VALUES (20, 1, 2, '2026-03-31', 1, '牛之心', '2026-03-31 15:26:19', 0);
INSERT INTO `pet_heart` VALUES (21, 1, 4, '2026-03-31', 1, '牛之心', '2026-03-31 15:26:19', 0);
INSERT INTO `pet_heart` VALUES (22, 1, 7, '2026-03-31', 1, '牛之心', '2026-03-31 15:26:19', 0);
INSERT INTO `pet_heart` VALUES (23, 1, 8, '2026-03-31', 1, '牛之心', '2026-03-31 15:26:19', 0);
INSERT INTO `pet_heart` VALUES (24, 1, 19, '2026-03-31', 1, '牛之心', '2026-03-31 15:26:19', 0);
INSERT INTO `pet_heart` VALUES (25, 1, 17, '2026-03-31', 1, '牛之心', '2026-03-31 15:26:19', 0);
INSERT INTO `pet_heart` VALUES (26, 1, 30, '2026-03-31', 2, '牛之心', '2026-03-31 15:26:19', 0);
INSERT INTO `pet_heart` VALUES (27, 1, 24, '2026-03-31', 1, '水豚之心', '2026-03-31 21:24:53', 0);
INSERT INTO `pet_heart` VALUES (28, 1, 6, '2026-03-31', 1, '牛之心', '2026-03-31 23:40:33', 0);
INSERT INTO `pet_heart` VALUES (29, 1, 9, '2026-03-31', 1, '牛之心', '2026-03-31 23:40:33', 0);
INSERT INTO `pet_heart` VALUES (30, 1, 12, '2026-03-31', 1, '牛之心', '2026-03-31 23:40:33', 0);
INSERT INTO `pet_heart` VALUES (31, 1, 13, '2026-03-31', 1, '牛之心', '2026-03-31 23:40:33', 0);
INSERT INTO `pet_heart` VALUES (32, 1, 14, '2026-03-31', 1, '牛之心', '2026-03-31 23:40:33', 0);
INSERT INTO `pet_heart` VALUES (33, 1, 15, '2026-03-31', 1, '牛之心', '2026-03-31 23:40:33', 0);
INSERT INTO `pet_heart` VALUES (34, 1, 21, '2026-03-31', 1, '牛之心', '2026-03-31 23:40:33', 0);
INSERT INTO `pet_heart` VALUES (35, 1, 23, '2026-03-31', 1, '牛之心', '2026-03-31 23:40:33', 0);
-- 后续 pet_heart 数据（2026-04-01 起，相同角色同日期合并 count）
INSERT INTO `pet_heart` VALUES (36, 1, 3, '2026-04-01', 1, '牛之心', '2026-04-01 12:42:46', 0);
INSERT INTO `pet_heart` VALUES (37, 1, 5, '2026-04-01', 2, '牛之心', '2026-04-01 12:42:46', 0);
INSERT INTO `pet_heart` VALUES (38, 1, 9, '2026-04-01', 1, '牛之心', '2026-04-01 12:42:46', 0);
INSERT INTO `pet_heart` VALUES (39, 1, 12, '2026-04-01', 1, '牛之心', '2026-04-01 12:42:46', 0);
INSERT INTO `pet_heart` VALUES (40, 1, 13, '2026-04-01', 1, '牛之心', '2026-04-01 12:42:46', 0);
INSERT INTO `pet_heart` VALUES (41, 1, 16, '2026-04-01', 2, '牛之心', '2026-04-01 12:42:46', 0);
INSERT INTO `pet_heart` VALUES (42, 1, 20, '2026-04-01', 1, '牛之心', '2026-04-01 12:42:46', 0);
INSERT INTO `pet_heart` VALUES (43, 1, 17, '2026-04-01', 1, '牛之心', '2026-04-01 12:42:46', 0);
INSERT INTO `pet_heart` VALUES (44, 1, 30, '2026-04-01', 1, '牛之心', '2026-04-01 12:42:46', 0);
INSERT INTO `pet_heart` VALUES (45, 1, 23, '2026-04-01', 1, '牛之心', '2026-04-01 12:43:38', 0);
INSERT INTO `pet_heart` VALUES (46, 1, 24, '2026-04-01', 1, '水豚之心', '2026-04-01 12:43:38', 0);
INSERT INTO `pet_heart` VALUES (47, 2, 25, '2026-04-01', 1, '牛之心', '2026-04-01 12:45:34', 1);
INSERT INTO `pet_heart` VALUES (48, 2, 33, '2026-04-01', 1, '水豚之心', '2026-04-01 12:45:34', 1);
INSERT INTO `pet_heart` VALUES (49, 1, 4, '2026-04-01', 1, '牛之心', '2026-04-01 23:26:49', 0);
INSERT INTO `pet_heart` VALUES (50, 1, 7, '2026-04-01', 1, '牛之心', '2026-04-01 23:26:49', 0);
INSERT INTO `pet_heart` VALUES (51, 1, 19, '2026-04-01', 1, '牛之心', '2026-04-01 23:26:49', 0);
INSERT INTO `pet_heart` VALUES (52, 1, 22, '2026-04-01', 1, '牛之心', '2026-04-01 23:26:49', 0);
-- 2026-04-02 起的数据（已合并同日期同角色）
INSERT INTO `pet_heart` VALUES (53, 1, 1, '2026-04-02', 2, '牛之心', '2026-04-02 12:11:33', 0);
INSERT INTO `pet_heart` VALUES (54, 1, 6, '2026-04-02', 1, '牛之心', '2026-04-02 12:11:33', 0);
INSERT INTO `pet_heart` VALUES (55, 1, 8, '2026-04-02', 2, '牛之心', '2026-04-02 12:11:33', 0);
INSERT INTO `pet_heart` VALUES (56, 1, 10, '2026-04-02', 1, '牛之心', '2026-04-02 12:11:33', 0);
INSERT INTO `pet_heart` VALUES (57, 1, 12, '2026-04-02', 1, '牛之心', '2026-04-02 12:11:33', 0);
INSERT INTO `pet_heart` VALUES (58, 1, 14, '2026-04-02', 2, '牛之心', '2026-04-02 12:11:33', 0);
INSERT INTO `pet_heart` VALUES (59, 1, 13, '2026-04-02', 1, '牛之心', '2026-04-02 12:11:33', 0);
INSERT INTO `pet_heart` VALUES (60, 1, 15, '2026-04-02', 2, '牛之心', '2026-04-02 12:11:33', 0);
INSERT INTO `pet_heart` VALUES (61, 1, 16, '2026-04-02', 2, '牛之心', '2026-04-02 12:11:33', 0);
INSERT INTO `pet_heart` VALUES (62, 1, 20, '2026-04-02', 2, '牛之心', '2026-04-02 12:11:33', 0);
INSERT INTO `pet_heart` VALUES (63, 1, 17, '2026-04-02', 1, '牛之心', '2026-04-02 12:11:33', 0);
INSERT INTO `pet_heart` VALUES (64, 1, 30, '2026-04-02', 2, '牛之心', '2026-04-02 12:11:33', 0);
INSERT INTO `pet_heart` VALUES (65, 1, 23, '2026-04-02', 1, '牛之心', '2026-04-02 12:11:33', 0);
INSERT INTO `pet_heart` VALUES (66, 1, 2, '2026-04-02', 1, '牛之心', '2026-04-02 23:39:33', 0);
INSERT INTO `pet_heart` VALUES (67, 1, 4, '2026-04-02', 1, '牛之心', '2026-04-02 23:39:33', 0);
INSERT INTO `pet_heart` VALUES (68, 1, 5, '2026-04-02', 1, '牛之心', '2026-04-02 23:39:33', 0);
INSERT INTO `pet_heart` VALUES (69, 1, 11, '2026-04-02', 1, '牛之心', '2026-04-02 23:39:33', 0);
INSERT INTO `pet_heart` VALUES (70, 1, 19, '2026-04-02', 1, '牛之心', '2026-04-02 23:39:33', 0);
INSERT INTO `pet_heart` VALUES (71, 1, 22, '2026-04-02', 1, '牛之心', '2026-04-02 23:39:33', 0);
-- 2026-04-03 及之后的数据（已合并）
INSERT INTO `pet_heart` VALUES (72, 1, 2, '2026-04-03', 2, '牛之心', '2026-04-03 13:21:47', 0);
INSERT INTO `pet_heart` VALUES (73, 1, 5, '2026-04-03', 1, '牛之心', '2026-04-03 13:21:47', 0);
INSERT INTO `pet_heart` VALUES (74, 1, 6, '2026-04-03', 1, '牛之心', '2026-04-03 13:21:47', 0);
INSERT INTO `pet_heart` VALUES (75, 1, 7, '2026-04-03', 1, '牛之心', '2026-04-03 13:21:47', 0);
INSERT INTO `pet_heart` VALUES (76, 1, 9, '2026-04-03', 1, '牛之心', '2026-04-03 13:21:47', 0);
INSERT INTO `pet_heart` VALUES (77, 1, 12, '2026-04-03', 2, '牛之心', '2026-04-03 13:21:47', 0);
INSERT INTO `pet_heart` VALUES (78, 1, 13, '2026-04-03', 2, '牛之心', '2026-04-03 13:21:47', 0);
INSERT INTO `pet_heart` VALUES (79, 1, 21, '2026-04-03', 1, '牛之心', '2026-04-03 13:21:47', 0);
INSERT INTO `pet_heart` VALUES (80, 1, 17, '2026-04-03', 2, '牛之心', '2026-04-03 13:21:47', 0);
INSERT INTO `pet_heart` VALUES (81, 1, 30, '2026-04-03', 1, '牛之心', '2026-04-03 13:21:47', 0);
INSERT INTO `pet_heart` VALUES (82, 1, 23, '2026-04-03', 2, '牛之心', '2026-04-03 13:21:47', 0);
INSERT INTO `pet_heart` VALUES (83, 1, 24, '2026-04-03', 1, '水豚之心', '2026-04-03 13:22:20', 0);
INSERT INTO `pet_heart` VALUES (84, 1, 1, '2026-04-03', 1, '牛之心', '2026-04-04 00:03:42', 0);
INSERT INTO `pet_heart` VALUES (85, 1, 3, '2026-04-03', 1, '牛之心', '2026-04-04 00:03:50', 0);
INSERT INTO `pet_heart` VALUES (86, 1, 4, '2026-04-03', 1, '牛之心', '2026-04-04 00:03:54', 0);
INSERT INTO `pet_heart` VALUES (87, 1, 10, '2026-04-03', 1, '牛之心', '2026-04-04 00:04:01', 0);
INSERT INTO `pet_heart` VALUES (88, 1, 11, '2026-04-03', 1, '牛之心', '2026-04-04 00:04:05', 0);
INSERT INTO `pet_heart` VALUES (89, 1, 14, '2026-04-03', 1, '牛之心', '2026-04-04 00:04:13', 0);
INSERT INTO `pet_heart` VALUES (90, 1, 19, '2026-04-03', 1, '牛之心', '2026-04-04 00:04:19', 0);
INSERT INTO `pet_heart` VALUES (91, 1, 22, '2026-04-03', 1, '牛之心', '2026-04-04 00:04:25', 0);
INSERT INTO `pet_heart` VALUES (92, 1, 5, '2026-04-04', 2, '牛之心', '2026-04-04 14:01:23', 0);
INSERT INTO `pet_heart` VALUES (93, 1, 7, '2026-04-04', 2, '牛之心', '2026-04-04 14:01:23', 0);
INSERT INTO `pet_heart` VALUES (94, 1, 14, '2026-04-04', 1, '牛之心', '2026-04-04 14:01:23', 0);
INSERT INTO `pet_heart` VALUES (95, 1, 13, '2026-04-04', 2, '牛之心', '2026-04-04 14:01:23', 0);
INSERT INTO `pet_heart` VALUES (96, 1, 16, '2026-04-04', 2, '牛之心', '2026-04-04 14:01:23', 0);
INSERT INTO `pet_heart` VALUES (97, 1, 19, '2026-04-04', 1, '牛之心', '2026-04-04 14:01:23', 0);
INSERT INTO `pet_heart` VALUES (98, 1, 17, '2026-04-04', 1, '牛之心', '2026-04-04 14:01:23', 0);
INSERT INTO `pet_heart` VALUES (99, 1, 22, '2026-04-04', 1, '牛之心', '2026-04-04 14:01:23', 0);
INSERT INTO `pet_heart` VALUES (100, 1, 2, '2026-04-04', 1, '牛之心', '2026-04-04 23:29:49', 0);
INSERT INTO `pet_heart` VALUES (101, 1, 3, '2026-04-04', 1, '牛之心', '2026-04-04 23:29:49', 0);
INSERT INTO `pet_heart` VALUES (102, 1, 4, '2026-04-04', 1, '牛之心', '2026-04-04 23:29:49', 0);
INSERT INTO `pet_heart` VALUES (103, 1, 6, '2026-04-04', 1, '牛之心', '2026-04-04 23:29:49', 0);
INSERT INTO `pet_heart` VALUES (104, 1, 8, '2026-04-04', 1, '牛之心', '2026-04-04 23:29:49', 0);
INSERT INTO `pet_heart` VALUES (105, 1, 9, '2026-04-04', 1, '牛之心', '2026-04-04 23:29:49', 0);
INSERT INTO `pet_heart` VALUES (106, 1, 15, '2026-04-04', 1, '牛之心', '2026-04-04 23:29:49', 0);
INSERT INTO `pet_heart` VALUES (107, 1, 20, '2026-04-04', 1, '牛之心', '2026-04-04 23:29:49', 0);
INSERT INTO `pet_heart` VALUES (108, 1, 30, '2026-04-04', 1, '牛之心', '2026-04-04 23:29:49', 0);
INSERT INTO `pet_heart` VALUES (109, 1, 23, '2026-04-04', 1, '牛之心', '2026-04-04 23:29:49', 0);
INSERT INTO `pet_heart` VALUES (110, 1, 2, '2026-04-05', 2, '牛之心', '2026-04-05 12:10:23', 0);
INSERT INTO `pet_heart` VALUES (111, 1, 3, '2026-04-05', 1, '牛之心', '2026-04-05 12:10:23', 0);
INSERT INTO `pet_heart` VALUES (112, 1, 4, '2026-04-05', 2, '牛之心', '2026-04-05 12:10:23', 0);
INSERT INTO `pet_heart` VALUES (113, 1, 5, '2026-04-05', 1, '牛之心', '2026-04-05 12:10:23', 0);
INSERT INTO `pet_heart` VALUES (114, 1, 6, '2026-04-05', 1, '牛之心', '2026-04-05 12:10:23', 0);
INSERT INTO `pet_heart` VALUES (115, 1, 9, '2026-04-05', 1, '牛之心', '2026-04-05 12:10:23', 0);
INSERT INTO `pet_heart` VALUES (116, 1, 10, '2026-04-05', 1, '牛之心', '2026-04-05 12:10:23', 0);
INSERT INTO `pet_heart` VALUES (117, 1, 12, '2026-04-05', 1, '牛之心', '2026-04-05 12:10:23', 0);
INSERT INTO `pet_heart` VALUES (118, 1, 14, '2026-04-05', 2, '牛之心', '2026-04-05 12:10:23', 0);
INSERT INTO `pet_heart` VALUES (119, 1, 15, '2026-04-05', 1, '牛之心', '2026-04-05 12:10:23', 0);
INSERT INTO `pet_heart` VALUES (120, 1, 20, '2026-04-05', 1, '牛之心', '2026-04-05 12:10:23', 0);
INSERT INTO `pet_heart` VALUES (121, 1, 21, '2026-04-05', 2, '牛之心', '2026-04-05 12:10:23', 0);
INSERT INTO `pet_heart` VALUES (122, 1, 30, '2026-04-05', 2, '牛之心', '2026-04-05 12:10:23', 0);
INSERT INTO `pet_heart` VALUES (123, 1, 22, '2026-04-05', 2, '牛之心', '2026-04-05 12:10:23', 0);
INSERT INTO `pet_heart` VALUES (124, 1, 13, '2026-04-05', 1, '牛之心', '2026-04-05 23:38:07', 0);
INSERT INTO `pet_heart` VALUES (125, 1, 17, '2026-04-05', 1, '牛之心', '2026-04-05 23:38:07', 0);
INSERT INTO `pet_heart` VALUES (126, 1, 7, '2026-04-05', 1, '牛之心', '2026-04-05 23:38:07', 0);
INSERT INTO `pet_heart` VALUES (127, 1, 24, '2026-04-05', 1, '水豚之心', '2026-04-05 23:38:31', 0);
INSERT INTO `pet_heart` VALUES (128, 1, 1, '2026-04-06', 2, '牛之心', '2026-04-06 12:48:46', 0);
INSERT INTO `pet_heart` VALUES (129, 1, 3, '2026-04-06', 2, '牛之心', '2026-04-06 12:48:46', 0);
INSERT INTO `pet_heart` VALUES (130, 1, 5, '2026-04-06', 1, '牛之心', '2026-04-06 12:48:46', 0);
INSERT INTO `pet_heart` VALUES (131, 1, 9, '2026-04-06', 2, '牛之心', '2026-04-06 12:48:46', 0);
INSERT INTO `pet_heart` VALUES (132, 1, 12, '2026-04-06', 2, '牛之心', '2026-04-06 12:48:46', 0);
INSERT INTO `pet_heart` VALUES (133, 1, 13, '2026-04-06', 1, '牛之心', '2026-04-06 12:48:46', 0);
INSERT INTO `pet_heart` VALUES (134, 1, 15, '2026-04-06', 1, '牛之心', '2026-04-06 12:48:46', 0);
INSERT INTO `pet_heart` VALUES (135, 1, 16, '2026-04-06', 2, '牛之心', '2026-04-06 12:48:46', 0);
INSERT INTO `pet_heart` VALUES (136, 1, 19, '2026-04-06', 1, '牛之心', '2026-04-06 12:48:46', 0);
INSERT INTO `pet_heart` VALUES (137, 1, 21, '2026-04-06', 1, '牛之心', '2026-04-06 12:48:46', 0);
INSERT INTO `pet_heart` VALUES (138, 1, 7, '2026-04-06', 1, '牛之心', '2026-04-06 23:48:45', 0);
INSERT INTO `pet_heart` VALUES (139, 1, 10, '2026-04-06', 1, '牛之心', '2026-04-06 23:48:45', 0);
INSERT INTO `pet_heart` VALUES (140, 1, 11, '2026-04-06', 1, '牛之心', '2026-04-06 23:48:45', 0);
INSERT INTO `pet_heart` VALUES (141, 1, 17, '2026-04-06', 1, '牛之心', '2026-04-06 23:48:45', 0);
INSERT INTO `pet_heart` VALUES (142, 1, 22, '2026-04-06', 1, '牛之心', '2026-04-06 23:48:45', 0);
INSERT INTO `pet_heart` VALUES (143, 1, 23, '2026-04-06', 1, '牛之心', '2026-04-06 23:48:45', 0);
INSERT INTO `pet_heart` VALUES (144, 1, 4, '2026-04-07', 2, '牛之心', '2026-04-07 12:17:46', 0);
INSERT INTO `pet_heart` VALUES (145, 1, 7, '2026-04-07', 2, '牛之心', '2026-04-07 12:17:46', 0);
INSERT INTO `pet_heart` VALUES (146, 1, 8, '2026-04-07', 1, '牛之心', '2026-04-07 12:17:46', 0);
INSERT INTO `pet_heart` VALUES (147, 1, 19, '2026-04-07', 1, '牛之心', '2026-04-07 12:17:46', 0);
INSERT INTO `pet_heart` VALUES (148, 1, 23, '2026-04-07', 2, '牛之心', '2026-04-07 12:17:46', 0);
INSERT INTO `pet_heart` VALUES (149, 1, 16, '2026-04-07', 1, '牛之心', '2026-04-07 12:17:46', 0);
INSERT INTO `pet_heart` VALUES (150, 1, 21, '2026-04-07', 1, '牛之心', '2026-04-07 12:17:46', 0);
INSERT INTO `pet_heart` VALUES (151, 1, 6, '2026-04-07', 1, '牛之心', '2026-04-07 23:55:48', 0);
INSERT INTO `pet_heart` VALUES (152, 1, 9, '2026-04-07', 1, '牛之心', '2026-04-07 23:55:48', 0);
INSERT INTO `pet_heart` VALUES (153, 1, 10, '2026-04-07', 1, '牛之心', '2026-04-07 23:55:48', 0);
INSERT INTO `pet_heart` VALUES (154, 1, 11, '2026-04-07', 1, '牛之心', '2026-04-07 23:55:48', 0);
INSERT INTO `pet_heart` VALUES (155, 1, 14, '2026-04-07', 1, '牛之心', '2026-04-07 23:55:48', 0);
INSERT INTO `pet_heart` VALUES (156, 1, 13, '2026-04-07', 1, '牛之心', '2026-04-07 23:55:48', 0);
INSERT INTO `pet_heart` VALUES (157, 1, 15, '2026-04-07', 1, '牛之心', '2026-04-07 23:55:48', 0);
INSERT INTO `pet_heart` VALUES (158, 1, 3, '2026-04-08', 2, '牛之心', '2026-04-08 12:00:43', 0);
INSERT INTO `pet_heart` VALUES (159, 1, 4, '2026-04-08', 1, '牛之心', '2026-04-08 12:00:50', 0);
INSERT INTO `pet_heart` VALUES (160, 1, 14, '2026-04-08', 1, '牛之心', '2026-04-08 12:00:54', 0);
INSERT INTO `pet_heart` VALUES (161, 1, 15, '2026-04-08', 1, '牛之心', '2026-04-08 12:00:59', 0);
INSERT INTO `pet_heart` VALUES (162, 1, 17, '2026-04-08', 1, '牛之心', '2026-04-08 12:01:03', 0);
INSERT INTO `pet_heart` VALUES (163, 1, 24, '2026-04-08', 1, '水豚之心', '2026-04-08 12:01:10', 0);
INSERT INTO `pet_heart` VALUES (164, 1, 1, '2026-04-08', 1, '牛之心', '2026-04-08 23:58:12', 0);
INSERT INTO `pet_heart` VALUES (165, 1, 2, '2026-04-08', 1, '牛之心', '2026-04-08 23:58:12', 0);
INSERT INTO `pet_heart` VALUES (166, 1, 8, '2026-04-08', 1, '牛之心', '2026-04-08 23:58:12', 0);
INSERT INTO `pet_heart` VALUES (167, 1, 9, '2026-04-08', 1, '牛之心', '2026-04-08 23:58:12', 0);
INSERT INTO `pet_heart` VALUES (168, 1, 10, '2026-04-08', 1, '牛之心', '2026-04-08 23:58:12', 0);
INSERT INTO `pet_heart` VALUES (169, 1, 12, '2026-04-08', 1, '牛之心', '2026-04-08 23:58:12', 0);
INSERT INTO `pet_heart` VALUES (170, 1, 11, '2026-04-08', 1, '牛之心', '2026-04-08 23:58:12', 0);
INSERT INTO `pet_heart` VALUES (171, 1, 19, '2026-04-08', 1, '牛之心', '2026-04-08 23:58:12', 0);
INSERT INTO `pet_heart` VALUES (172, 1, 30, '2026-04-08', 1, '牛之心', '2026-04-08 23:58:12', 0);
INSERT INTO `pet_heart` VALUES (173, 1, 22, '2026-04-08', 1, '牛之心', '2026-04-08 23:58:12', 0);
INSERT INTO `pet_heart` VALUES (174, 1, 23, '2026-04-08', 1, '牛之心', '2026-04-08 23:58:12', 0);
INSERT INTO `pet_heart` VALUES (175, 1, 16, '2026-04-08', 1, '牛之心', '2026-04-08 23:58:12', 0);
INSERT INTO `pet_heart` VALUES (176, 1, 1, '2026-04-09', 2, '牛之心', '2026-04-09 11:57:04', 0);
INSERT INTO `pet_heart` VALUES (177, 1, 2, '2026-04-09', 1, '牛之心', '2026-04-09 11:57:04', 0);
INSERT INTO `pet_heart` VALUES (178, 1, 5, '2026-04-09', 2, '牛之心', '2026-04-09 11:57:04', 0);
INSERT INTO `pet_heart` VALUES (179, 1, 8, '2026-04-09', 1, '牛之心', '2026-04-09 11:57:04', 0);
INSERT INTO `pet_heart` VALUES (180, 1, 9, '2026-04-09', 1, '牛之心', '2026-04-09 11:57:04', 0);
INSERT INTO `pet_heart` VALUES (181, 1, 13, '2026-04-09', 2, '牛之心', '2026-04-09 11:57:04', 0);
INSERT INTO `pet_heart` VALUES (182, 1, 17, '2026-04-09', 2, '牛之心', '2026-04-09 11:57:04', 0);
INSERT INTO `pet_heart` VALUES (183, 1, 24, '2026-04-09', 2, '水豚之心', '2026-04-09 11:57:24', 0);
INSERT INTO `pet_heart` VALUES (184, 1, 4, '2026-04-09', 1, '牛之心', '2026-04-09 23:42:31', 0);
INSERT INTO `pet_heart` VALUES (185, 1, 6, '2026-04-09', 1, '牛之心', '2026-04-09 23:42:31', 0);
INSERT INTO `pet_heart` VALUES (186, 1, 15, '2026-04-09', 1, '牛之心', '2026-04-09 23:42:31', 0);
INSERT INTO `pet_heart` VALUES (187, 1, 16, '2026-04-09', 1, '牛之心', '2026-04-09 23:42:31', 0);
INSERT INTO `pet_heart` VALUES (188, 1, 19, '2026-04-09', 1, '牛之心', '2026-04-09 23:42:31', 0);
INSERT INTO `pet_heart` VALUES (189, 1, 20, '2026-04-09', 1, '牛之心', '2026-04-09 23:42:31', 0);
INSERT INTO `pet_heart` VALUES (190, 1, 21, '2026-04-09', 1, '牛之心', '2026-04-09 23:42:31', 0);
INSERT INTO `pet_heart` VALUES (191, 1, 30, '2026-04-09', 1, '牛之心', '2026-04-09 23:42:31', 0);
INSERT INTO `pet_heart` VALUES (192, 1, 22, '2026-04-09', 1, '牛之心', '2026-04-09 23:42:31', 0);
INSERT INTO `pet_heart` VALUES (193, 1, 4, '2026-04-10', 1, '牛之心', '2026-04-10 12:45:04', 0);
INSERT INTO `pet_heart` VALUES (194, 1, 11, '2026-04-10', 2, '牛之心', '2026-04-10 12:45:04', 0);
INSERT INTO `pet_heart` VALUES (195, 1, 14, '2026-04-10', 2, '牛之心', '2026-04-10 12:45:04', 0);
INSERT INTO `pet_heart` VALUES (196, 1, 15, '2026-04-10', 2, '牛之心', '2026-04-10 12:45:04', 0);
INSERT INTO `pet_heart` VALUES (197, 1, 16, '2026-04-10', 1, '牛之心', '2026-04-10 12:45:04', 0);
INSERT INTO `pet_heart` VALUES (198, 1, 20, '2026-04-10', 1, '牛之心', '2026-04-09 12:45:04', 0);
INSERT INTO `pet_heart` VALUES (199, 1, 17, '2026-04-10', 1, '牛之心', '2026-04-10 12:45:13', 0);
INSERT INTO `pet_heart` VALUES (200, 1, 24, '2026-04-10', 1, '水豚之心', '2026-04-10 12:45:13', 0);
INSERT INTO `pet_heart` VALUES (201, 1, 3, '2026-04-10', 1, '牛之心', '2026-04-10 23:58:22', 0);
INSERT INTO `pet_heart` VALUES (202, 1, 6, '2026-04-10', 1, '牛之心', '2026-04-10 23:58:22', 0);
INSERT INTO `pet_heart` VALUES (203, 1, 9, '2026-04-10', 1, '牛之心', '2026-04-10 23:58:22', 0);
INSERT INTO `pet_heart` VALUES (204, 1, 12, '2026-04-10', 1, '牛之心', '2026-04-10 23:58:22', 0);
INSERT INTO `pet_heart` VALUES (205, 1, 21, '2026-04-10', 1, '牛之心', '2026-04-10 23:58:22', 0);
INSERT INTO `pet_heart` VALUES (206, 1, 30, '2026-04-10', 1, '牛之心', '2026-04-10 23:58:22', 0);
INSERT INTO `pet_heart` VALUES (207, 1, 1, '2026-04-11', 1, '牛之心', '2026-04-11 12:09:44', 0);
INSERT INTO `pet_heart` VALUES (208, 1, 3, '2026-04-11', 1, '牛之心', '2026-04-11 12:09:44', 0);
INSERT INTO `pet_heart` VALUES (209, 1, 8, '2026-04-11', 2, '牛之心', '2026-04-11 12:09:44', 0);
INSERT INTO `pet_heart` VALUES (210, 1, 10, '2026-04-11', 1, '牛之心', '2026-04-11 12:09:44', 0);
INSERT INTO `pet_heart` VALUES (211, 1, 12, '2026-04-11', 1, '牛之心', '2026-04-11 12:09:44', 0);
INSERT INTO `pet_heart` VALUES (212, 1, 11, '2026-04-11', 2, '牛之心', '2026-04-11 12:09:44', 0);
INSERT INTO `pet_heart` VALUES (213, 1, 17, '2026-04-11', 1, '牛之心', '2026-04-11 12:09:45', 0);
INSERT INTO `pet_heart` VALUES (214, 1, 30, '2026-04-11', 1, '牛之心', '2026-04-11 12:09:45', 0);
INSERT INTO `pet_heart` VALUES (215, 1, 14, '2026-04-11', 2, '牛之心', '2026-04-11 12:09:45', 0);
INSERT INTO `pet_heart` VALUES (216, 1, 15, '2026-04-11', 1, '牛之心', '2026-04-11 12:09:45', 0);
INSERT INTO `pet_heart` VALUES (217, 1, 22, '2026-04-11', 2, '牛之心', '2026-04-11 12:09:45', 0);
INSERT INTO `pet_heart` VALUES (218, 1, 23, '2026-04-11', 2, '牛之心', '2026-04-11 12:09:45', 0);
INSERT INTO `pet_heart` VALUES (219, 1, 2, '2026-04-11', 1, '牛之心', '2026-04-11 23:31:48', 0);
INSERT INTO `pet_heart` VALUES (220, 1, 5, '2026-04-11', 1, '牛之心', '2026-04-11 23:31:48', 0);
INSERT INTO `pet_heart` VALUES (221, 1, 13, '2026-04-11', 1, '牛之心', '2026-04-11 23:31:48', 0);
INSERT INTO `pet_heart` VALUES (222, 1, 16, '2026-04-11', 1, '牛之心', '2026-04-11 23:31:48', 0);
INSERT INTO `pet_heart` VALUES (223, 1, 19, '2026-04-11', 1, '牛之心', '2026-04-11 23:31:48', 0);
INSERT INTO `pet_heart` VALUES (224, 1, 1, '2026-04-12', 1, '牛之心', '2026-04-12 12:16:08', 0);
INSERT INTO `pet_heart` VALUES (225, 1, 4, '2026-04-12', 1, '牛之心', '2026-04-12 12:16:08', 0);
INSERT INTO `pet_heart` VALUES (226, 1, 5, '2026-04-12', 1, '牛之心', '2026-04-12 12:16:08', 0);
INSERT INTO `pet_heart` VALUES (227, 1, 6, '2026-04-12', 1, '牛之心', '2026-04-12 12:16:08', 0);
INSERT INTO `pet_heart` VALUES (228, 1, 7, '2026-04-12', 1, '牛之心', '2026-04-12 12:16:08', 0);
INSERT INTO `pet_heart` VALUES (229, 1, 8, '2026-04-12', 1, '牛之心', '2026-04-12 12:16:08', 0);
INSERT INTO `pet_heart` VALUES (230, 1, 10, '2026-04-12', 1, '牛之心', '2026-04-12 12:16:08', 0);
INSERT INTO `pet_heart` VALUES (231, 1, 12, '2026-04-12', 1, '牛之心', '2026-04-12 12:16:08', 0);
INSERT INTO `pet_heart` VALUES (232, 1, 13, '2026-04-12', 1, '牛之心', '2026-04-12 12:16:08', 0);
INSERT INTO `pet_heart` VALUES (233, 1, 15, '2026-04-12', 1, '牛之心', '2026-04-12 12:16:08', 0);
INSERT INTO `pet_heart` VALUES (234, 1, 20, '2026-04-12', 1, '牛之心', '2026-04-12 12:16:08', 0);
INSERT INTO `pet_heart` VALUES (235, 1, 21, '2026-04-12', 1, '牛之心', '2026-04-12 12:16:08', 0);
INSERT INTO `pet_heart` VALUES (236, 1, 17, '2026-04-12', 1, '牛之心', '2026-04-12 12:16:08', 0);
INSERT INTO `pet_heart` VALUES (237, 1, 30, '2026-04-12', 1, '牛之心', '2026-04-12 12:16:08', 0);
INSERT INTO `pet_heart` VALUES (238, 1, 22, '2026-04-12', 1, '牛之心', '2026-04-12 12:16:08', 0);
INSERT INTO `pet_heart` VALUES (239, 1, 14, '2026-04-12', 1, '牛之心', '2026-04-12 12:51:32', 0);

-- ----------------------------
-- Table structure for user_info
-- ----------------------------
DROP TABLE IF EXISTS `user_info`;
CREATE TABLE `user_info` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `username` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '用户名',
  `password` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '密码',
  `total_balance` bigint NOT NULL DEFAULT 0 COMMENT '当前总金币',
  `max_health_points` int NOT NULL DEFAULT 100 COMMENT '最大生命值',
  `max_defense_value` int NOT NULL DEFAULT 10 COMMENT '最大防御值',
  `created_at` datetime NOT NULL COMMENT '创建时间',
  `updated_at` datetime NOT NULL COMMENT '更新时间',
  `deleted` int NOT NULL DEFAULT 0 COMMENT '逻辑删除标志',
  PRIMARY KEY (`id`),
  UNIQUE INDEX `username`(`username`)
) ENGINE = InnoDB AUTO_INCREMENT = 3 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '用户信息表';

INSERT INTO `user_info` VALUES (1, '沉眠之海', 'tthszyyzqs', 7792, 1680, 164, '2026-03-30 11:12:50', '2026-03-30 11:12:50', 0);
INSERT INTO `user_info` VALUES (2, '枫gg', '123456', 100, 100, 10, '2026-03-31 11:03:26', '2026-03-31 11:03:26', 0);

-- ----------------------------
-- Table structure for character_dispatch_period
-- ----------------------------
DROP TABLE IF EXISTS `character_dispatch_period`;
CREATE TABLE `character_dispatch_period` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `user_id` bigint NOT NULL COMMENT '所属用户ID',
  `character_id` bigint NOT NULL COMMENT '角色ID',
  `start_date` date NOT NULL COMMENT '派遣开始日期',
  `end_date` date NULL DEFAULT NULL COMMENT '派遣结束日期，NULL=仍在派遣中',
  `created_at` datetime NOT NULL COMMENT '创建时间',
  `updated_at` datetime NOT NULL COMMENT '更新时间',
  `deleted` int NOT NULL DEFAULT 0 COMMENT '逻辑删除标志',
  PRIMARY KEY (`id`),
  INDEX `idx_user_character`(`user_id`, `character_id`)
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '角色派遣期表';

SET FOREIGN_KEY_CHECKS = 1;
