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
  `sort` int NOT NULL DEFAULT 0 COMMENT '排序权重',
  `created_at` datetime NOT NULL COMMENT '创建时间',
  `updated_at` datetime NOT NULL COMMENT '更新时间',
  `deleted` int NOT NULL DEFAULT 0 COMMENT '逻辑删除标志',
  PRIMARY KEY (`id`),
  INDEX `idx_user_id`(`user_id`),
  UNIQUE INDEX `uk_user_name`(`user_id`, `name`)
) ENGINE = InnoDB AUTO_INCREMENT = 19 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '游戏角色表';

-- 用户1的角色
INSERT INTO `game_character` VALUES (1, 1, '终有结果', 0, '2026-04-12 00:00:00', '2026-04-12 00:00:00', 0);
INSERT INTO `game_character` VALUES (2, 1, '终有结果2', 1, '2026-04-12 00:00:00', '2026-04-12 00:00:00', 0);
INSERT INTO `game_character` VALUES (3, 1, '终有结果3', 2, '2026-04-12 00:00:00', '2026-04-12 00:00:00', 0);
INSERT INTO `game_character` VALUES (4, 1, '终有结果4', 3, '2026-04-12 00:00:00', '2026-04-12 00:00:00', 0);
INSERT INTO `game_character` VALUES (5, 1, '终有结果5', 4, '2026-04-12 00:00:00', '2026-04-12 00:00:00', 0);
INSERT INTO `game_character` VALUES (6, 1, '终有结果6', 5, '2026-04-12 00:00:00', '2026-04-12 00:00:00', 0);
INSERT INTO `game_character` VALUES (7, 1, '迷路的小鹿', 6, '2026-04-12 00:00:00', '2026-04-12 00:00:00', 0);
INSERT INTO `game_character` VALUES (8, 1, '迷路的小鹿2', 7, '2026-04-12 00:00:00', '2026-04-12 00:00:00', 0);
INSERT INTO `game_character` VALUES (9, 1, '迷路的小鹿3', 8, '2026-04-12 00:00:00', '2026-04-12 00:00:00', 0);
INSERT INTO `game_character` VALUES (10, 1, '迷路的小鹿4', 9, '2026-04-12 00:00:00', '2026-04-12 00:00:00', 0);
INSERT INTO `game_character` VALUES (11, 1, '迷路的小鹿5', 10, '2026-04-12 00:00:00', '2026-04-12 00:00:00', 0);
INSERT INTO `game_character` VALUES (12, 1, '迷路的小鹿6', 11, '2026-04-12 00:00:00', '2026-04-12 00:00:00', 0);
INSERT INTO `game_character` VALUES (13, 1, '你纯哥1', 12, '2026-04-12 00:00:00', '2026-04-12 00:00:00', 0);
INSERT INTO `game_character` VALUES (14, 1, '你纯哥2', 13, '2026-04-12 00:00:00', '2026-04-12 00:00:00', 0);
INSERT INTO `game_character` VALUES (15, 1, '你纯哥3', 14, '2026-04-12 00:00:00', '2026-04-12 00:00:00', 0);
INSERT INTO `game_character` VALUES (16, 1, '你纯哥4', 15, '2026-04-12 00:00:00', '2026-04-12 00:00:00', 0);
INSERT INTO `game_character` VALUES (17, 1, '小纯5', 16, '2026-04-12 00:00:00', '2026-04-12 00:00:00', 0);
INSERT INTO `game_character` VALUES (18, 1, '小纯6', 17, '2026-04-12 00:00:00', '2026-04-12 00:00:00', 0);
INSERT INTO `game_character` VALUES (19, 1, '小纯7', 18, '2026-04-12 00:00:00', '2026-04-12 00:00:00', 0);
INSERT INTO `game_character` VALUES (20, 1, '小纯8', 19, '2026-04-12 00:00:00', '2026-04-12 00:00:00', 0);
INSERT INTO `game_character` VALUES (21, 1, '小纯9', 20, '2026-04-12 00:00:00', '2026-04-12 00:00:00', 0);
INSERT INTO `game_character` VALUES (22, 1, '度半问旋', 21, '2026-04-12 00:00:00', '2026-04-12 00:00:00', 0);
INSERT INTO `game_character` VALUES (23, 1, '寻桃痴安', 22, '2026-04-12 00:00:00', '2026-04-12 00:00:00', 0);
INSERT INTO `game_character` VALUES (24, 1, '沉眠之海', 23, '2026-04-12 00:00:00', '2026-04-12 00:00:00', 0);
-- 用户2的角色
INSERT INTO `game_character` VALUES (25, 2, '终有结果', 0, '2026-04-12 00:00:00', '2026-04-12 00:00:00', 0);
INSERT INTO `game_character` VALUES (26, 2, '终有结果2', 1, '2026-04-12 00:00:00', '2026-04-12 00:00:00', 0);
INSERT INTO `game_character` VALUES (27, 2, '终有结果4', 2, '2026-04-12 00:00:00', '2026-04-12 00:00:00', 0);
INSERT INTO `game_character` VALUES (28, 2, '迷路的小鹿', 3, '2026-04-12 00:00:00', '2026-04-12 00:00:00', 0);
INSERT INTO `game_character` VALUES (29, 2, '迷路的小鹿2', 4, '2026-04-12 00:00:00', '2026-04-12 00:00:00', 0);
INSERT INTO `game_character` VALUES (30, 2, '小纯5', 5, '2026-04-12 00:00:00', '2026-04-12 00:00:00', 0);
INSERT INTO `game_character` VALUES (31, 2, '小纯6', 6, '2026-04-12 00:00:00', '2026-04-12 00:00:00', 0);
INSERT INTO `game_character` VALUES (32, 2, '小纯7', 7, '2026-04-12 00:00:00', '2026-04-12 00:00:00', 0);
INSERT INTO `game_character` VALUES (33, 2, '沉眠之海', 8, '2026-04-12 00:00:00', '2026-04-12 00:00:00', 0);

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
INSERT INTO `legendary_quest` VALUES (1, 1, 6, '2026-04-01', '寒月木', '牛之心', 0, NULL, '2026-04-01 12:09:01', 1);
INSERT INTO `legendary_quest` VALUES (2, 1, 6, '2026-04-01', '冰龙草', '牛之心', 0, NULL, '2026-04-01 12:09:15', 0);
INSERT INTO `legendary_quest` VALUES (3, 1, 12, '2026-04-01', '寒月木', '牛之心', 0, NULL, '2026-04-01 12:18:12', 0);
INSERT INTO `legendary_quest` VALUES (4, 1, 19, '2026-04-02', '寒月木', '牛之心', 0, NULL, '2026-04-02 11:50:25', 0);
INSERT INTO `legendary_quest` VALUES (5, 1, 21, '2026-04-02', '夕阳花', '牛之心', 0, NULL, '2026-04-02 11:54:07', 0);
INSERT INTO `legendary_quest` VALUES (6, 1, 15, '2026-04-02', '寒月木', '牛之心', 0, NULL, '2026-04-02 12:02:52', 0);
INSERT INTO `legendary_quest` VALUES (7, 1, 9, '2026-04-03', '寒月木', '牛之心', 0, NULL, '2026-04-03 11:24:49', 0);
INSERT INTO `legendary_quest` VALUES (8, 1, 20, '2026-04-03', '夕阳花', '牛之心', 0, NULL, '2026-04-03 11:35:02', 0);
INSERT INTO `legendary_quest` VALUES (9, 1, 3, '2026-04-05', '寒月木', '牛之心', 0, NULL, '2026-04-05 11:08:49', 0);
INSERT INTO `legendary_quest` VALUES (10, 1, 23, '2026-04-05', '寒月木', '牛之心', 0, NULL, '2026-04-05 11:32:18', 0);
INSERT INTO `legendary_quest` VALUES (11, 1, 17, '2026-04-06', '火龙草', '牛之心', 0, NULL, '2026-04-06 11:46:57', 0);
INSERT INTO `legendary_quest` VALUES (12, 1, 19, '2026-04-07', '寒月木', '牛之心', 0, NULL, '2026-04-07 11:17:43', 0);
INSERT INTO `legendary_quest` VALUES (13, 1, 20, '2026-04-07', '冰龙草', '牛之心', 0, NULL, '2026-04-07 11:18:56', 0);
INSERT INTO `legendary_quest` VALUES (14, 1, 4, '2026-04-08', '火龙草', '牛之心', 0, NULL, '2026-04-08 11:26:47', 0);
INSERT INTO `legendary_quest` VALUES (15, 1, 20, '2026-04-08', '寒月木', '牛之心', 0, NULL, '2026-04-08 11:41:16', 0);
INSERT INTO `legendary_quest` VALUES (16, 1, 3, '2026-04-09', '寒月木', '牛之心', 0, NULL, '2026-04-09 11:13:01', 0);
INSERT INTO `legendary_quest` VALUES (17, 1, 24, '2026-04-09', '寒月木', '水豚之心', 0, NULL, '2026-04-09 11:13:07', 0);
INSERT INTO `legendary_quest` VALUES (18, 1, 8, '2026-04-09', '寒月木', '牛之心', 0, NULL, '2026-04-09 11:23:04', 0);
INSERT INTO `legendary_quest` VALUES (19, 1, 20, '2026-04-11', '火龙草', '牛之心', 0, NULL, '2026-04-11 11:45:57', 0);
INSERT INTO `legendary_quest` VALUES (20, 1, 12, '2026-04-12', '冰龙草', '牛之心', 0, NULL, '2026-04-12 11:47:56', 0);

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

-- ----------------------------
-- Table structure for user_note
-- ----------------------------
DROP TABLE IF EXISTS `user_note`;
CREATE TABLE `user_note` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `user_id` bigint NOT NULL COMMENT '用户ID',
  `content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '便签内容',
  `created_at` datetime NOT NULL COMMENT '创建时间',
  `updated_at` datetime NOT NULL COMMENT '更新时间',
  `deleted` int NOT NULL DEFAULT 0 COMMENT '逻辑删除标志',
  PRIMARY KEY (`id`),
  INDEX `idx_user_id`(`user_id`)
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '用户便签表';

-- ----------------------------
-- Table structure for user_module_config
-- ----------------------------
DROP TABLE IF EXISTS `user_module_config`;
CREATE TABLE `user_module_config` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `user_id` bigint NOT NULL COMMENT '用户ID',
  `module_code` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '模块代码',
  `is_readable` tinyint NOT NULL DEFAULT 1 COMMENT '是否允许读取：0=否，1=是',
  `is_writable` tinyint NOT NULL DEFAULT 1 COMMENT '是否允许写入：0=否，1=是',
  `created_at` datetime NOT NULL COMMENT '创建时间',
  `updated_at` datetime NOT NULL COMMENT '更新时间',
  `deleted` int NOT NULL DEFAULT 0 COMMENT '逻辑删除标志',
  PRIMARY KEY (`id`),
  INDEX `idx_user_id`(`user_id`),
  UNIQUE INDEX `uk_user_module`(`user_id`, `module_code`)
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '用户模块配置表';

SET FOREIGN_KEY_CHECKS = 1;
