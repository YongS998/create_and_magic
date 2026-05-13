/*
 Navicat Premium Dump SQL

 Source Server         : root
 Source Server Type    : MySQL
 Source Server Version : 80034 (8.0.34)
 Source Host           : localhost:3306
 Source Schema         : create_and_magic_backup

 Target Server Type    : MySQL
 Target Server Version : 80034 (8.0.34)
 File Encoding         : 65001

 Date: 12/05/2026 20:25:45
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for bait_ball_recipe
-- ----------------------------
DROP TABLE IF EXISTS `bait_ball_recipe`;
CREATE TABLE `bait_ball_recipe`  (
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
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 6 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '诱饵球配方表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of bait_ball_recipe
-- ----------------------------
INSERT INTO `bait_ball_recipe` VALUES (1, '小蚯蚓诱饵球', 5, 20, 0, NULL, 4, 1, '2026-04-12 16:36:04', '2026-04-12 16:36:04', 0);
INSERT INTO `bait_ball_recipe` VALUES (2, '大蚯蚓诱饵球', 10, 40, 0, NULL, 4, 2, '2026-04-12 16:36:04', '2026-04-12 16:36:04', 0);
INSERT INTO `bait_ball_recipe` VALUES (3, '小龙虾诱饵球', 75, 75, 600, '小龙虾', 4, 4, '2026-04-12 16:36:04', '2026-04-12 16:36:04', 0);
INSERT INTO `bait_ball_recipe` VALUES (4, '小闸蟹诱饵球', 75, 75, 600, '小闸蟹', 4, 5, '2026-04-12 16:36:04', '2026-04-12 16:36:04', 0);
INSERT INTO `bait_ball_recipe` VALUES (5, '蚯蚓王诱饵球', 15, 60, 0, NULL, 4, 3, '2026-04-12 16:36:04', '2026-04-12 16:36:04', 0);

-- ----------------------------
-- Table structure for coin_record
-- ----------------------------
DROP TABLE IF EXISTS `coin_record`;
CREATE TABLE `coin_record`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `user_id` bigint NOT NULL COMMENT '用户ID',
  `date` date NOT NULL COMMENT '日期',
  `balance_change` bigint NOT NULL COMMENT '金币变化值（正数收入，负数支出）',
  `today_balance` bigint NOT NULL COMMENT '当天的总金币数',
  `created_at` datetime NOT NULL COMMENT '创建时间',
  `deleted` int NOT NULL DEFAULT 0 COMMENT '逻辑删除标志',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_user_id`(`user_id` ASC) USING BTREE,
  INDEX `idx_date`(`date` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 52 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '金币记录表' ROW_FORMAT = Dynamic;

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
INSERT INTO `coin_record` VALUES (22, 1, '2026-04-12', 37, 7829, '2026-04-12 23:36:52', 0);
INSERT INTO `coin_record` VALUES (23, 1, '2026-04-13', 86, 7915, '2026-04-13 23:56:38', 0);
INSERT INTO `coin_record` VALUES (24, 1, '2026-04-14', 95, 8010, '2026-04-14 23:54:12', 0);
INSERT INTO `coin_record` VALUES (25, 1, '2026-04-15', 110, 8120, '2026-04-15 23:39:55', 0);
INSERT INTO `coin_record` VALUES (26, 1, '2026-04-16', 32, 8152, '2026-04-16 23:35:18', 0);
INSERT INTO `coin_record` VALUES (27, 1, '2026-04-17', 80, 8232, '2026-04-17 23:29:10', 0);
INSERT INTO `coin_record` VALUES (28, 1, '2026-04-18', 78, 8310, '2026-04-18 23:31:31', 0);
INSERT INTO `coin_record` VALUES (29, 1, '2026-04-19', 79, 8389, '2026-04-19 23:06:12', 0);
INSERT INTO `coin_record` VALUES (30, 1, '2026-04-20', 131, 8520, '2026-04-20 23:34:58', 0);
INSERT INTO `coin_record` VALUES (31, 1, '2026-04-21', 149, 8669, '2026-04-21 23:14:29', 0);
INSERT INTO `coin_record` VALUES (32, 1, '2026-04-22', 143, 8812, '2026-04-22 23:28:07', 0);
INSERT INTO `coin_record` VALUES (33, 1, '2026-04-23', 146, 8958, '2026-04-23 23:25:59', 0);
INSERT INTO `coin_record` VALUES (34, 1, '2026-04-24', 111, 9069, '2026-04-24 23:24:35', 0);
INSERT INTO `coin_record` VALUES (35, 1, '2026-04-25', 144, 9213, '2026-04-25 23:23:55', 0);
INSERT INTO `coin_record` VALUES (36, 1, '2026-04-26', 133, 9346, '2026-04-26 23:48:17', 0);
INSERT INTO `coin_record` VALUES (37, 1, '2026-04-27', 241, 9587, '2026-04-27 23:27:57', 0);
INSERT INTO `coin_record` VALUES (38, 1, '2026-04-28', 140, 9727, '2026-04-28 11:29:15', 0);
INSERT INTO `coin_record` VALUES (39, 1, '2026-04-29', 230, 9957, '2026-04-29 23:19:45', 0);
INSERT INTO `coin_record` VALUES (40, 1, '2026-04-30', 256, 10213, '2026-04-30 12:04:46', 0);
INSERT INTO `coin_record` VALUES (41, 1, '2026-05-01', 96, 10309, '2026-05-01 23:35:34', 0);
INSERT INTO `coin_record` VALUES (42, 1, '2026-05-02', 91, 10400, '2026-05-02 23:53:06', 0);
INSERT INTO `coin_record` VALUES (43, 1, '2026-05-03', 0, 10400, '2026-05-03 23:34:25', 0);
INSERT INTO `coin_record` VALUES (44, 1, '2026-05-04', 64, 10464, '2026-05-04 23:34:39', 0);
INSERT INTO `coin_record` VALUES (45, 1, '2026-05-05', -29, 10435, '2026-05-05 23:26:09', 0);
INSERT INTO `coin_record` VALUES (46, 1, '2026-05-06', 81, 10516, '2026-05-06 23:30:43', 0);
INSERT INTO `coin_record` VALUES (47, 1, '2026-05-07', 0, 10516, '2026-05-07 23:18:15', 0);
INSERT INTO `coin_record` VALUES (48, 1, '2026-05-08', 387, 10903, '2026-05-08 23:17:31', 0);
INSERT INTO `coin_record` VALUES (49, 1, '2026-05-09', 0, 10903, '2026-05-09 12:11:00', 0);
INSERT INTO `coin_record` VALUES (50, 1, '2026-05-10', 234, 11137, '2026-05-10 12:11:55', 0);
INSERT INTO `coin_record` VALUES (51, 1, '2026-05-11', 82, 11219, '2026-05-11 23:49:55', 0);

-- ----------------------------
-- Table structure for fishing_robot_position
-- ----------------------------
DROP TABLE IF EXISTS `fishing_robot_position`;
CREATE TABLE `fishing_robot_position`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '位置名称',
  `sort_order` int NOT NULL DEFAULT 0 COMMENT '排序权重',
  `created_at` datetime NOT NULL COMMENT '创建时间',
  `deleted` int NOT NULL DEFAULT 0 COMMENT '逻辑删除标志',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 4 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '钓鱼机器人位置表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of fishing_robot_position
-- ----------------------------
INSERT INTO `fishing_robot_position` VALUES (1, '郁金香平原-旧冰湖', 1, '2026-04-12 16:36:04', 0);
INSERT INTO `fishing_robot_position` VALUES (2, '枯骨山脉-织礼湖', 2, '2026-04-12 16:36:04', 0);
INSERT INTO `fishing_robot_position` VALUES (3, '孤影雪山-心悦河', 3, '2026-04-12 16:36:04', 0);

-- ----------------------------
-- Table structure for fishing_robot_record
-- ----------------------------
DROP TABLE IF EXISTS `fishing_robot_record`;
CREATE TABLE `fishing_robot_record`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `user_id` bigint NOT NULL COMMENT '所属用户ID',
  `character_id` bigint NOT NULL COMMENT '关联角色ID',
  `position_id` bigint NOT NULL COMMENT '关联位置ID',
  `recipe_id` bigint NOT NULL COMMENT '诱饵球配方ID',
  `bait_ball_count` int NOT NULL COMMENT '诱饵球数量(1-6)',
  `start_time` datetime NOT NULL COMMENT '开始时间',
  `created_at` datetime NOT NULL COMMENT '创建时间',
  `deleted` int NOT NULL DEFAULT 0 COMMENT '逻辑删除标志',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_user_character`(`user_id` ASC, `character_id` ASC) USING BTREE,
  INDEX `idx_user_date`(`user_id` ASC, `start_time` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 3 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '钓鱼记录表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of fishing_robot_record
-- ----------------------------
INSERT INTO `fishing_robot_record` VALUES (1, 1, 24, 2, 1, 6, '2026-04-12 00:00:00', '2026-04-12 23:39:11', 0);
INSERT INTO `fishing_robot_record` VALUES (2, 1, 1, 1, 1, 6, '2026-04-13 00:00:00', '2026-04-13 10:37:15', 1);

-- ----------------------------
-- Table structure for furnace_category
-- ----------------------------
DROP TABLE IF EXISTS `furnace_category`;
CREATE TABLE `furnace_category`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '分类名称',
  `sort_order` int NOT NULL DEFAULT 0 COMMENT '排序权重',
  `created_at` datetime NOT NULL COMMENT '创建时间',
  `updated_at` datetime NOT NULL COMMENT '更新时间',
  `deleted` int NOT NULL DEFAULT 0 COMMENT '逻辑删除标志',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 4 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '熔炉分类表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of furnace_category
-- ----------------------------
INSERT INTO `furnace_category` VALUES (1, '魔法熔炉', 1, '2026-03-30 22:38:07', '2026-03-30 22:38:07', 0);
INSERT INTO `furnace_category` VALUES (2, '熔炉', 0, '2026-03-30 22:38:30', '2026-03-30 22:38:30', 0);
INSERT INTO `furnace_category` VALUES (3, '采集工厂', 2, '2026-03-30 22:38:42', '2026-03-30 22:38:42', 0);

-- ----------------------------
-- Table structure for furnace_record
-- ----------------------------
DROP TABLE IF EXISTS `furnace_record`;
CREATE TABLE `furnace_record`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `category_id` bigint NOT NULL COMMENT '关联熔炉分类ID',
  `smelt_material` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '熔炼材料名称',
  `fuel_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '燃料名称',
  `fuel_count` int NOT NULL DEFAULT 0 COMMENT '熔炼一组所需燃料数量',
  `remark` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '备注',
  `created_at` datetime NOT NULL COMMENT '创建时间',
  `updated_at` datetime NOT NULL COMMENT '更新时间',
  `deleted` int NOT NULL DEFAULT 0 COMMENT '逻辑删除标志',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_category_id`(`category_id` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 13 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '熔炉时间管理表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of furnace_record
-- ----------------------------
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
CREATE TABLE `game_character`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `user_id` bigint NOT NULL COMMENT '所属用户ID',
  `name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '角色名',
  `account_remark` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '账号备注',
  `created_at` datetime NOT NULL COMMENT '创建时间',
  `updated_at` datetime NOT NULL COMMENT '更新时间',
  `deleted` int NOT NULL DEFAULT 0 COMMENT '逻辑删除标志',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `uk_user_name`(`user_id` ASC, `name` ASC) USING BTREE,
  INDEX `idx_user_id`(`user_id` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 34 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '游戏角色表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of game_character
-- ----------------------------
INSERT INTO `game_character` VALUES (1, 1, '终有结果', '牛之心', '2026-04-12 00:00:00', '2026-04-12 00:00:00', 0);
INSERT INTO `game_character` VALUES (2, 1, '终有结果2', '牛之心', '2026-04-12 00:00:00', '2026-04-12 00:00:00', 0);
INSERT INTO `game_character` VALUES (3, 1, '终有结果3', '牛之心', '2026-04-12 00:00:00', '2026-04-12 00:00:00', 0);
INSERT INTO `game_character` VALUES (4, 1, '终有结果4', '牛之心', '2026-04-12 00:00:00', '2026-04-12 00:00:00', 0);
INSERT INTO `game_character` VALUES (5, 1, '终有结果5', '牛之心', '2026-04-12 00:00:00', '2026-04-12 00:00:00', 0);
INSERT INTO `game_character` VALUES (6, 1, '终有结果6', '牛之心', '2026-04-12 00:00:00', '2026-04-12 00:00:00', 0);
INSERT INTO `game_character` VALUES (7, 1, '迷路的小鹿', '牛之心', '2026-04-12 00:00:00', '2026-04-12 00:00:00', 0);
INSERT INTO `game_character` VALUES (8, 1, '迷路的小鹿2', '牛之心', '2026-04-12 00:00:00', '2026-04-12 00:00:00', 0);
INSERT INTO `game_character` VALUES (9, 1, '迷路的小鹿3', '牛之心', '2026-04-12 00:00:00', '2026-04-12 00:00:00', 0);
INSERT INTO `game_character` VALUES (10, 1, '迷路的小鹿4', '牛之心', '2026-04-12 00:00:00', '2026-04-12 00:00:00', 0);
INSERT INTO `game_character` VALUES (11, 1, '迷路的小鹿5', '牛之心', '2026-04-12 00:00:00', '2026-04-12 00:00:00', 0);
INSERT INTO `game_character` VALUES (12, 1, '迷路的小鹿6', '牛之心', '2026-04-12 00:00:00', '2026-04-12 00:00:00', 0);
INSERT INTO `game_character` VALUES (13, 1, '你纯哥1', '牛之心', '2026-04-12 00:00:00', '2026-04-12 00:00:00', 0);
INSERT INTO `game_character` VALUES (14, 1, '你纯哥2', '牛之心', '2026-04-12 00:00:00', '2026-04-12 00:00:00', 0);
INSERT INTO `game_character` VALUES (15, 1, '你纯哥3', '牛之心', '2026-04-12 00:00:00', '2026-04-12 00:00:00', 0);
INSERT INTO `game_character` VALUES (16, 1, '你纯哥4', '牛之心', '2026-04-12 00:00:00', '2026-04-12 00:00:00', 0);
INSERT INTO `game_character` VALUES (17, 1, '小纯5', '牛之心', '2026-04-12 00:00:00', '2026-04-12 00:00:00', 0);
INSERT INTO `game_character` VALUES (18, 1, '小纯6', '牛之心', '2026-04-12 00:00:00', '2026-04-12 00:00:00', 0);
INSERT INTO `game_character` VALUES (19, 1, '小纯7', '牛之心', '2026-04-12 00:00:00', '2026-04-12 00:00:00', 0);
INSERT INTO `game_character` VALUES (20, 1, '小纯8', '牛之心', '2026-04-12 00:00:00', '2026-04-12 00:00:00', 0);
INSERT INTO `game_character` VALUES (21, 1, '小纯9', '牛之心', '2026-04-12 00:00:00', '2026-04-12 00:00:00', 0);
INSERT INTO `game_character` VALUES (22, 1, '度半问旋', '牛之心', '2026-04-12 00:00:00', '2026-04-12 00:00:00', 0);
INSERT INTO `game_character` VALUES (23, 1, '寻桃痴安', '牛之心', '2026-04-12 00:00:00', '2026-04-12 00:00:00', 0);
INSERT INTO `game_character` VALUES (24, 1, '沉眠之海°', '水豚之心', '2026-04-12 00:00:00', '2026-04-12 00:00:00', 0);

-- ----------------------------
-- Table structure for game_goal
-- ----------------------------
DROP TABLE IF EXISTS `game_goal`;
CREATE TABLE `game_goal`  (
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
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_user_id`(`user_id` ASC) USING BTREE,
  INDEX `idx_is_pinned`(`user_id` ASC, `is_pinned` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 4 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '游戏目标表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of game_goal
-- ----------------------------
INSERT INTO `game_goal` VALUES (2, 1, 1, '寒月大剑与双斧皮肤', '寒月武器皮肤礼盒', 430, 730, 34, 24820, 11137, 0, 0, 0, 0, 0, 1, '2026-03-30 13:24:44', '2026-03-30 13:24:44', 0);
INSERT INTO `game_goal` VALUES (3, 2, 1, '获取一整套圣诞套装', '圣诞礼盒', 100, 300, 20, 6000, 100, 0, 0, 0, 0, 1, 0, '2026-03-31 11:45:06', '2026-03-31 11:45:06', 0);

-- ----------------------------
-- Table structure for legendary_quest
-- ----------------------------
DROP TABLE IF EXISTS `legendary_quest`;
CREATE TABLE `legendary_quest`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `user_id` bigint NOT NULL COMMENT '用户ID',
  `character_id` bigint NOT NULL DEFAULT 0 COMMENT '关联角色ID',
  `date` date NOT NULL COMMENT '日期',
  `quest_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '任务名称',
  `account_remark` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '账号备注',
  `created_at` datetime NOT NULL COMMENT '创建时间',
  `deleted` int NOT NULL DEFAULT 0 COMMENT '逻辑删除标志',
  `dispatched` tinyint NOT NULL DEFAULT 0 COMMENT '是否派遣：0=未派遣，1=已派遣',
  `next_character_id` bigint NULL DEFAULT NULL COMMENT '完成后宠物给谁',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_user_id`(`user_id` ASC, `character_id` ASC, `date` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 90 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '传说任务表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of legendary_quest
-- ----------------------------
INSERT INTO `legendary_quest` VALUES (1, 1, 6, '2026-04-01', '寒月木', NULL, '2026-04-01 12:09:01', 1, 0, NULL);
INSERT INTO `legendary_quest` VALUES (2, 1, 6, '2026-04-01', '冰龙草', NULL, '2026-04-01 12:09:15', 0, 1, NULL);
INSERT INTO `legendary_quest` VALUES (3, 1, 12, '2026-04-01', '寒月木', NULL, '2026-04-01 12:18:12', 0, 1, NULL);
INSERT INTO `legendary_quest` VALUES (4, 1, 19, '2026-04-02', '寒月木', NULL, '2026-04-02 11:50:25', 0, 1, NULL);
INSERT INTO `legendary_quest` VALUES (5, 1, 21, '2026-04-02', '夕阳花', NULL, '2026-04-02 11:54:07', 0, 1, NULL);
INSERT INTO `legendary_quest` VALUES (6, 1, 15, '2026-04-02', '寒月木', NULL, '2026-04-02 12:02:52', 0, 1, NULL);
INSERT INTO `legendary_quest` VALUES (7, 1, 9, '2026-04-03', '寒月木', NULL, '2026-04-03 11:24:49', 0, 1, NULL);
INSERT INTO `legendary_quest` VALUES (8, 1, 20, '2026-04-03', '夕阳花', NULL, '2026-04-03 11:35:02', 0, 1, NULL);
INSERT INTO `legendary_quest` VALUES (9, 1, 3, '2026-04-05', '寒月木', NULL, '2026-04-05 11:08:49', 0, 1, NULL);
INSERT INTO `legendary_quest` VALUES (10, 1, 23, '2026-04-05', '寒月木', NULL, '2026-04-05 11:32:18', 0, 1, NULL);
INSERT INTO `legendary_quest` VALUES (11, 1, 17, '2026-04-06', '火龙草', NULL, '2026-04-06 11:46:57', 0, 1, NULL);
INSERT INTO `legendary_quest` VALUES (12, 1, 19, '2026-04-07', '寒月木', NULL, '2026-04-07 11:17:43', 0, 1, NULL);
INSERT INTO `legendary_quest` VALUES (13, 1, 20, '2026-04-07', '冰龙草', NULL, '2026-04-07 11:18:56', 0, 1, NULL);
INSERT INTO `legendary_quest` VALUES (14, 1, 4, '2026-04-08', '火龙草', NULL, '2026-04-08 11:26:47', 0, 1, NULL);
INSERT INTO `legendary_quest` VALUES (15, 1, 20, '2026-04-08', '寒月木', NULL, '2026-04-08 11:41:16', 0, 1, NULL);
INSERT INTO `legendary_quest` VALUES (16, 1, 3, '2026-04-09', '寒月木', NULL, '2026-04-09 11:13:01', 0, 1, NULL);
INSERT INTO `legendary_quest` VALUES (17, 1, 24, '2026-04-09', '寒月木', NULL, '2026-04-09 11:13:07', 0, 1, NULL);
INSERT INTO `legendary_quest` VALUES (18, 1, 8, '2026-04-09', '寒月木', NULL, '2026-04-09 11:23:04', 0, 1, NULL);
INSERT INTO `legendary_quest` VALUES (19, 1, 20, '2026-04-11', '火龙草', NULL, '2026-04-11 11:45:57', 0, 1, NULL);
INSERT INTO `legendary_quest` VALUES (20, 1, 11, '2026-04-12', '冰龙草', NULL, '2026-04-12 11:47:56', 0, 1, NULL);
INSERT INTO `legendary_quest` VALUES (21, 1, 17, '2026-04-13', '寒月木', NULL, '2026-04-13 12:02:05', 0, 1, NULL);
INSERT INTO `legendary_quest` VALUES (22, 1, 21, '2026-04-14', '寒月木', NULL, '2026-04-14 11:55:48', 0, 1, NULL);
INSERT INTO `legendary_quest` VALUES (23, 1, 20, '2026-04-15', '夕阳花', NULL, '2026-04-15 11:32:47', 0, 1, NULL);
INSERT INTO `legendary_quest` VALUES (24, 1, 11, '2026-04-16', '火龙草', NULL, '2026-04-16 11:52:39', 0, 1, NULL);
INSERT INTO `legendary_quest` VALUES (25, 1, 22, '2026-04-16', '夕阳花', NULL, '2026-04-16 12:07:59', 0, 1, NULL);
INSERT INTO `legendary_quest` VALUES (26, 1, 11, '2026-04-17', '寒月木', NULL, '2026-04-17 11:22:38', 0, 1, NULL);
INSERT INTO `legendary_quest` VALUES (27, 1, 23, '2026-04-17', '寒月木', NULL, '2026-04-17 11:39:40', 0, 1, NULL);
INSERT INTO `legendary_quest` VALUES (28, 1, 2, '2026-04-20', '寒月木', NULL, '2026-04-20 11:58:23', 0, 1, NULL);
INSERT INTO `legendary_quest` VALUES (29, 1, 20, '2026-04-20', '寒月木', NULL, '2026-04-20 12:13:57', 0, 1, NULL);
INSERT INTO `legendary_quest` VALUES (30, 1, 11, '2026-04-21', '寒月木', NULL, '2026-04-21 11:08:54', 0, 1, NULL);
INSERT INTO `legendary_quest` VALUES (31, 1, 22, '2026-04-21', '夕阳花', NULL, '2026-04-21 11:19:46', 0, 1, NULL);
INSERT INTO `legendary_quest` VALUES (32, 1, 15, '2026-04-21', '寒月木', NULL, '2026-04-21 11:23:09', 0, 1, NULL);
INSERT INTO `legendary_quest` VALUES (33, 1, 17, '2026-04-22', '寒月木', NULL, '2026-04-22 13:02:37', 0, 1, NULL);
INSERT INTO `legendary_quest` VALUES (34, 1, 17, '2026-04-22', '夕阳花', NULL, '2026-04-22 13:02:42', 0, 1, NULL);
INSERT INTO `legendary_quest` VALUES (35, 1, 9, '2026-04-23', '寒月木', NULL, '2026-04-23 12:42:57', 0, 1, NULL);
INSERT INTO `legendary_quest` VALUES (36, 1, 14, '2026-04-23', '寒月木', NULL, '2026-04-23 12:48:18', 0, 1, NULL);
INSERT INTO `legendary_quest` VALUES (37, 1, 19, '2026-04-23', '寒月木', NULL, '2026-04-23 12:51:06', 0, 1, NULL);
INSERT INTO `legendary_quest` VALUES (38, 1, 20, '2026-04-23', '寒月木', NULL, '2026-04-23 12:52:29', 0, 1, NULL);
INSERT INTO `legendary_quest` VALUES (39, 1, 21, '2026-04-23', '寒月木', NULL, '2026-04-23 12:54:23', 0, 1, NULL);
INSERT INTO `legendary_quest` VALUES (40, 1, 22, '2026-04-23', '冰龙草', NULL, '2026-04-23 12:59:27', 0, 1, NULL);
INSERT INTO `legendary_quest` VALUES (41, 1, 16, '2026-04-23', '寒月木', NULL, '2026-04-23 13:03:36', 0, 1, NULL);
INSERT INTO `legendary_quest` VALUES (42, 1, 3, '2026-04-24', '火龙草', NULL, '2026-04-24 11:10:58', 0, 1, NULL);
INSERT INTO `legendary_quest` VALUES (43, 1, 15, '2026-04-24', '夕阳花', NULL, '2026-04-24 11:38:51', 0, 1, NULL);
INSERT INTO `legendary_quest` VALUES (44, 1, 16, '2026-04-24', '寒月木', NULL, '2026-04-24 11:40:39', 0, 1, NULL);
INSERT INTO `legendary_quest` VALUES (45, 1, 19, '2026-04-25', '寒月木', NULL, '2026-04-25 11:35:20', 0, 1, NULL);
INSERT INTO `legendary_quest` VALUES (46, 1, 17, '2026-04-25', '寒月木', NULL, '2026-04-25 11:39:13', 0, 1, NULL);
INSERT INTO `legendary_quest` VALUES (47, 1, 15, '2026-04-25', '寒月木', NULL, '2026-04-25 11:44:29', 0, 1, NULL);
INSERT INTO `legendary_quest` VALUES (48, 1, 8, '2026-04-26', '寒月木', NULL, '2026-04-26 11:13:15', 0, 1, NULL);
INSERT INTO `legendary_quest` VALUES (49, 1, 14, '2026-04-26', '火龙草', NULL, '2026-04-26 11:19:20', 0, 1, NULL);
INSERT INTO `legendary_quest` VALUES (50, 1, 22, '2026-04-26', '深海珊瑚', NULL, '2026-04-26 11:28:58', 0, 1, 8);
INSERT INTO `legendary_quest` VALUES (51, 1, 23, '2026-04-26', '冰龙草', NULL, '2026-04-26 11:30:09', 0, 1, 14);
INSERT INTO `legendary_quest` VALUES (52, 1, 16, '2026-04-26', '火龙草', NULL, '2026-04-26 11:32:44', 0, 1, NULL);
INSERT INTO `legendary_quest` VALUES (53, 1, 6, '2026-04-27', '寒月木', NULL, '2026-04-27 11:03:16', 0, 1, NULL);
INSERT INTO `legendary_quest` VALUES (54, 1, 7, '2026-04-27', '夕阳花', NULL, '2026-04-27 11:04:25', 0, 1, NULL);
INSERT INTO `legendary_quest` VALUES (55, 1, 24, '2026-04-28', '寒月木', NULL, '2026-04-28 10:11:36', 0, 1, NULL);
INSERT INTO `legendary_quest` VALUES (56, 1, 5, '2026-04-28', '深海珊瑚', NULL, '2026-04-28 11:00:36', 0, 1, 24);
INSERT INTO `legendary_quest` VALUES (57, 1, 11, '2026-04-28', '冰龙草', NULL, '2026-04-28 11:09:44', 0, 1, 21);
INSERT INTO `legendary_quest` VALUES (58, 1, 21, '2026-04-28', '冰龙草', NULL, '2026-04-28 11:15:58', 0, 1, NULL);
INSERT INTO `legendary_quest` VALUES (59, 1, 12, '2026-04-29', '寒月木', NULL, '2026-04-29 11:19:37', 0, 1, NULL);
INSERT INTO `legendary_quest` VALUES (60, 1, 21, '2026-04-30', '寒月木', NULL, '2026-04-30 11:48:21', 0, 1, NULL);
INSERT INTO `legendary_quest` VALUES (61, 1, 16, '2026-04-30', '深海珊瑚', NULL, '2026-04-30 11:57:17', 0, 1, 21);
INSERT INTO `legendary_quest` VALUES (62, 1, 24, '2026-05-01', '寒月木', NULL, '2026-05-01 09:42:39', 0, 1, 14);
INSERT INTO `legendary_quest` VALUES (63, 1, 14, '2026-05-01', '寒月木', NULL, '2026-05-01 11:56:13', 0, 1, NULL);
INSERT INTO `legendary_quest` VALUES (64, 1, 13, '2026-05-01', '寒月木', NULL, '2026-05-01 12:16:07', 0, 1, NULL);
INSERT INTO `legendary_quest` VALUES (65, 1, 16, '2026-05-01', '深海珊瑚', NULL, '2026-05-01 12:36:33', 0, 1, 13);
INSERT INTO `legendary_quest` VALUES (66, 1, 6, '2026-05-02', '火龙草', NULL, '2026-05-02 11:03:00', 0, 1, NULL);
INSERT INTO `legendary_quest` VALUES (67, 1, 8, '2026-05-02', '寒月木', NULL, '2026-05-02 11:07:47', 0, 1, NULL);
INSERT INTO `legendary_quest` VALUES (68, 1, 24, '2026-05-03', '寒月木', NULL, '2026-05-03 11:22:34', 0, 1, 10);
INSERT INTO `legendary_quest` VALUES (69, 1, 10, '2026-05-03', '寒月木', NULL, '2026-05-03 11:38:38', 0, 1, NULL);
INSERT INTO `legendary_quest` VALUES (70, 1, 16, '2026-05-03', '寒月木', NULL, '2026-05-03 11:56:28', 0, 1, NULL);
INSERT INTO `legendary_quest` VALUES (71, 1, 1, '2026-05-05', '深海珊瑚', NULL, '2026-05-05 10:56:27', 0, 1, 2);
INSERT INTO `legendary_quest` VALUES (72, 1, 2, '2026-05-05', '深海珊瑚', NULL, '2026-05-05 10:59:58', 0, 1, NULL);
INSERT INTO `legendary_quest` VALUES (73, 1, 13, '2026-05-05', '寒月木', NULL, '2026-05-05 11:13:01', 0, 1, NULL);
INSERT INTO `legendary_quest` VALUES (74, 1, 14, '2026-05-06', '深海珊瑚', NULL, '2026-05-06 11:10:54', 0, 1, NULL);
INSERT INTO `legendary_quest` VALUES (75, 1, 13, '2026-05-07', '夕阳花', NULL, '2026-05-07 11:23:14', 0, 1, 21);
INSERT INTO `legendary_quest` VALUES (76, 1, 21, '2026-05-07', '夕阳花', NULL, '2026-05-07 11:31:20', 0, 1, NULL);
INSERT INTO `legendary_quest` VALUES (77, 1, 14, '2026-05-08', '冰龙草', NULL, '2026-05-08 11:38:51', 0, 1, NULL);
INSERT INTO `legendary_quest` VALUES (78, 1, 19, '2026-05-08', '深海珊瑚', NULL, '2026-05-08 11:41:42', 0, 1, 16);
INSERT INTO `legendary_quest` VALUES (79, 1, 16, '2026-05-08', '寒月木', NULL, '2026-05-08 11:52:55', 0, 1, NULL);
INSERT INTO `legendary_quest` VALUES (80, 1, 20, '2026-05-09', '寒月木', NULL, '2026-05-09 11:15:53', 0, 1, 17);
INSERT INTO `legendary_quest` VALUES (81, 1, 18, '2026-05-09', '火龙草', NULL, '2026-05-09 11:18:48', 0, 1, 16);
INSERT INTO `legendary_quest` VALUES (82, 1, 17, '2026-05-09', '寒月木', NULL, '2026-05-09 11:19:55', 0, 1, NULL);
INSERT INTO `legendary_quest` VALUES (83, 1, 16, '2026-05-09', '火龙草', NULL, '2026-05-09 11:25:27', 0, 1, NULL);
INSERT INTO `legendary_quest` VALUES (84, 1, 24, '2026-05-10', '寒月木', NULL, '2026-05-10 12:10:13', 0, 1, NULL);
INSERT INTO `legendary_quest` VALUES (85, 1, 9, '2026-05-11', '寒月木', NULL, '2026-05-11 10:57:31', 0, 1, 19);
INSERT INTO `legendary_quest` VALUES (86, 1, 9, '2026-05-11', '夕阳花', NULL, '2026-05-11 10:57:34', 0, 1, 20);
INSERT INTO `legendary_quest` VALUES (87, 1, 19, '2026-05-11', '寒月木', NULL, '2026-05-11 11:05:06', 0, 1, NULL);
INSERT INTO `legendary_quest` VALUES (88, 1, 20, '2026-05-11', '冰龙草', NULL, '2026-05-11 11:06:18', 0, 1, NULL);
INSERT INTO `legendary_quest` VALUES (89, 1, 21, '2026-05-11', '寒月木', NULL, '2026-05-11 11:07:44', 0, 1, NULL);

-- ----------------------------
-- Table structure for pet_heart
-- ----------------------------
DROP TABLE IF EXISTS `pet_heart`;
CREATE TABLE `pet_heart`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `user_id` bigint NOT NULL COMMENT '用户ID',
  `character_id` bigint NOT NULL DEFAULT 0 COMMENT '关联角色ID',
  `date` date NOT NULL COMMENT '日期',
  `count` int NOT NULL DEFAULT 1 COMMENT '获得宠物之心次数',
  `account_remark` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '账号备注',
  `created_at` datetime NOT NULL COMMENT '创建时间',
  `deleted` int NOT NULL DEFAULT 0 COMMENT '逻辑删除标志',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `uk_user_char_date`(`user_id` ASC, `character_id` ASC, `date` ASC) USING BTREE,
  INDEX `idx_user_id`(`user_id` ASC) USING BTREE,
  INDEX `idx_date`(`date` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 736 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '宠物之心记录表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of pet_heart
-- ----------------------------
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
INSERT INTO `pet_heart` VALUES (20, 1, 2, '2026-03-31', 1, '牛之心', '2026-03-31 15:26:19', 0);
INSERT INTO `pet_heart` VALUES (21, 1, 4, '2026-03-31', 1, '牛之心', '2026-03-31 15:26:19', 0);
INSERT INTO `pet_heart` VALUES (22, 1, 7, '2026-03-31', 1, '牛之心', '2026-03-31 15:26:19', 0);
INSERT INTO `pet_heart` VALUES (23, 1, 8, '2026-03-31', 1, '牛之心', '2026-03-31 15:26:19', 0);
INSERT INTO `pet_heart` VALUES (24, 1, 19, '2026-03-31', 1, '牛之心', '2026-03-31 15:26:19', 0);
INSERT INTO `pet_heart` VALUES (25, 1, 17, '2026-03-31', 1, '牛之心', '2026-03-31 15:26:19', 0);
INSERT INTO `pet_heart` VALUES (27, 1, 24, '2026-03-31', 1, '水豚之心', '2026-03-31 21:24:53', 0);
INSERT INTO `pet_heart` VALUES (28, 1, 6, '2026-03-31', 1, '牛之心', '2026-03-31 23:40:33', 0);
INSERT INTO `pet_heart` VALUES (29, 1, 9, '2026-03-31', 1, '牛之心', '2026-03-31 23:40:33', 0);
INSERT INTO `pet_heart` VALUES (30, 1, 12, '2026-03-31', 1, '牛之心', '2026-03-31 23:40:33', 0);
INSERT INTO `pet_heart` VALUES (31, 1, 13, '2026-03-31', 1, '牛之心', '2026-03-31 23:40:33', 0);
INSERT INTO `pet_heart` VALUES (32, 1, 14, '2026-03-31', 1, '牛之心', '2026-03-31 23:40:33', 0);
INSERT INTO `pet_heart` VALUES (33, 1, 15, '2026-03-31', 1, '牛之心', '2026-03-31 23:40:33', 0);
INSERT INTO `pet_heart` VALUES (34, 1, 21, '2026-03-31', 1, '牛之心', '2026-03-31 23:40:33', 0);
INSERT INTO `pet_heart` VALUES (35, 1, 23, '2026-03-31', 1, '牛之心', '2026-03-31 23:40:33', 0);
INSERT INTO `pet_heart` VALUES (36, 1, 3, '2026-04-01', 1, '牛之心', '2026-04-01 12:42:46', 0);
INSERT INTO `pet_heart` VALUES (37, 1, 5, '2026-04-01', 2, '牛之心', '2026-04-01 12:42:46', 0);
INSERT INTO `pet_heart` VALUES (38, 1, 9, '2026-04-01', 1, '牛之心', '2026-04-01 12:42:46', 0);
INSERT INTO `pet_heart` VALUES (39, 1, 12, '2026-04-01', 1, '牛之心', '2026-04-01 12:42:46', 0);
INSERT INTO `pet_heart` VALUES (40, 1, 13, '2026-04-01', 1, '牛之心', '2026-04-01 12:42:46', 0);
INSERT INTO `pet_heart` VALUES (41, 1, 16, '2026-04-01', 2, '牛之心', '2026-04-01 12:42:46', 0);
INSERT INTO `pet_heart` VALUES (42, 1, 20, '2026-04-01', 1, '牛之心', '2026-04-01 12:42:46', 0);
INSERT INTO `pet_heart` VALUES (43, 1, 17, '2026-04-01', 1, '牛之心', '2026-04-01 12:42:46', 0);
INSERT INTO `pet_heart` VALUES (45, 1, 23, '2026-04-01', 1, '牛之心', '2026-04-01 12:43:38', 0);
INSERT INTO `pet_heart` VALUES (46, 1, 24, '2026-04-01', 1, '水豚之心', '2026-04-01 12:43:38', 0);
INSERT INTO `pet_heart` VALUES (49, 1, 4, '2026-04-01', 1, '牛之心', '2026-04-01 23:26:49', 0);
INSERT INTO `pet_heart` VALUES (50, 1, 7, '2026-04-01', 1, '牛之心', '2026-04-01 23:26:49', 0);
INSERT INTO `pet_heart` VALUES (51, 1, 19, '2026-04-01', 1, '牛之心', '2026-04-01 23:26:49', 0);
INSERT INTO `pet_heart` VALUES (52, 1, 22, '2026-04-01', 1, '牛之心', '2026-04-01 23:26:49', 0);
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
INSERT INTO `pet_heart` VALUES (65, 1, 23, '2026-04-02', 1, '牛之心', '2026-04-02 12:11:33', 0);
INSERT INTO `pet_heart` VALUES (66, 1, 2, '2026-04-02', 1, '牛之心', '2026-04-02 23:39:33', 0);
INSERT INTO `pet_heart` VALUES (67, 1, 4, '2026-04-02', 1, '牛之心', '2026-04-02 23:39:33', 0);
INSERT INTO `pet_heart` VALUES (68, 1, 5, '2026-04-02', 1, '牛之心', '2026-04-02 23:39:33', 0);
INSERT INTO `pet_heart` VALUES (69, 1, 11, '2026-04-02', 1, '牛之心', '2026-04-02 23:39:33', 0);
INSERT INTO `pet_heart` VALUES (70, 1, 19, '2026-04-02', 1, '牛之心', '2026-04-02 23:39:33', 0);
INSERT INTO `pet_heart` VALUES (71, 1, 22, '2026-04-02', 1, '牛之心', '2026-04-02 23:39:33', 0);
INSERT INTO `pet_heart` VALUES (72, 1, 2, '2026-04-03', 2, '牛之心', '2026-04-03 13:21:47', 0);
INSERT INTO `pet_heart` VALUES (73, 1, 5, '2026-04-03', 1, '牛之心', '2026-04-03 13:21:47', 0);
INSERT INTO `pet_heart` VALUES (74, 1, 6, '2026-04-03', 1, '牛之心', '2026-04-03 13:21:47', 0);
INSERT INTO `pet_heart` VALUES (75, 1, 7, '2026-04-03', 1, '牛之心', '2026-04-03 13:21:47', 0);
INSERT INTO `pet_heart` VALUES (76, 1, 9, '2026-04-03', 1, '牛之心', '2026-04-03 13:21:47', 0);
INSERT INTO `pet_heart` VALUES (77, 1, 12, '2026-04-03', 2, '牛之心', '2026-04-03 13:21:47', 0);
INSERT INTO `pet_heart` VALUES (78, 1, 13, '2026-04-03', 2, '牛之心', '2026-04-03 13:21:47', 0);
INSERT INTO `pet_heart` VALUES (79, 1, 21, '2026-04-03', 1, '牛之心', '2026-04-03 13:21:47', 0);
INSERT INTO `pet_heart` VALUES (80, 1, 17, '2026-04-03', 2, '牛之心', '2026-04-03 13:21:47', 0);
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
INSERT INTO `pet_heart` VALUES (207, 1, 1, '2026-04-11', 1, '牛之心', '2026-04-11 12:09:44', 0);
INSERT INTO `pet_heart` VALUES (208, 1, 3, '2026-04-11', 1, '牛之心', '2026-04-11 12:09:44', 0);
INSERT INTO `pet_heart` VALUES (209, 1, 8, '2026-04-11', 2, '牛之心', '2026-04-11 12:09:44', 0);
INSERT INTO `pet_heart` VALUES (210, 1, 10, '2026-04-11', 1, '牛之心', '2026-04-11 12:09:44', 0);
INSERT INTO `pet_heart` VALUES (211, 1, 12, '2026-04-11', 1, '牛之心', '2026-04-11 12:09:44', 0);
INSERT INTO `pet_heart` VALUES (212, 1, 11, '2026-04-11', 2, '牛之心', '2026-04-11 12:09:44', 0);
INSERT INTO `pet_heart` VALUES (213, 1, 17, '2026-04-11', 1, '牛之心', '2026-04-11 12:09:45', 0);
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
INSERT INTO `pet_heart` VALUES (225, 1, 4, '2026-04-12', 2, '牛之心', '2026-04-12 12:16:08', 0);
INSERT INTO `pet_heart` VALUES (226, 1, 5, '2026-04-12', 2, '牛之心', '2026-04-12 12:16:08', 0);
INSERT INTO `pet_heart` VALUES (227, 1, 6, '2026-04-12', 1, '牛之心', '2026-04-12 12:16:08', 0);
INSERT INTO `pet_heart` VALUES (228, 1, 7, '2026-04-12', 1, '牛之心', '2026-04-12 12:16:08', 0);
INSERT INTO `pet_heart` VALUES (229, 1, 8, '2026-04-12', 1, '牛之心', '2026-04-12 12:16:08', 0);
INSERT INTO `pet_heart` VALUES (230, 1, 10, '2026-04-12', 2, '牛之心', '2026-04-12 12:16:08', 0);
INSERT INTO `pet_heart` VALUES (231, 1, 12, '2026-04-12', 1, '牛之心', '2026-04-12 12:16:08', 0);
INSERT INTO `pet_heart` VALUES (232, 1, 13, '2026-04-12', 1, '牛之心', '2026-04-12 12:16:08', 0);
INSERT INTO `pet_heart` VALUES (233, 1, 15, '2026-04-12', 2, '牛之心', '2026-04-12 12:16:08', 0);
INSERT INTO `pet_heart` VALUES (234, 1, 20, '2026-04-12', 1, '牛之心', '2026-04-12 12:16:08', 0);
INSERT INTO `pet_heart` VALUES (235, 1, 21, '2026-04-12', 1, '牛之心', '2026-04-12 12:16:08', 0);
INSERT INTO `pet_heart` VALUES (236, 1, 17, '2026-04-12', 2, '牛之心', '2026-04-12 12:16:08', 0);
INSERT INTO `pet_heart` VALUES (238, 1, 22, '2026-04-12', 1, '牛之心', '2026-04-12 12:16:08', 0);
INSERT INTO `pet_heart` VALUES (239, 1, 14, '2026-04-12', 1, '牛之心', '2026-04-12 12:51:32', 0);
INSERT INTO `pet_heart` VALUES (240, 1, 11, '2026-04-12', 1, '牛之心', '2026-04-12 23:38:23', 0);
INSERT INTO `pet_heart` VALUES (241, 1, 18, '2026-04-12', 1, '牛之心', '2026-04-12 23:38:31', 0);
INSERT INTO `pet_heart` VALUES (242, 1, 23, '2026-04-12', 1, '牛之心', '2026-04-12 23:38:38', 0);
INSERT INTO `pet_heart` VALUES (243, 1, 16, '2026-04-12', 1, '牛之心', '2026-04-12 23:38:43', 0);
INSERT INTO `pet_heart` VALUES (244, 1, 3, '2026-04-13', 1, '牛之心', '2026-04-13 11:40:24', 0);
INSERT INTO `pet_heart` VALUES (245, 1, 2, '2026-04-13', 2, '牛之心', '2026-04-13 11:41:19', 0);
INSERT INTO `pet_heart` VALUES (246, 1, 5, '2026-04-13', 1, '牛之心', '2026-04-13 11:43:30', 0);
INSERT INTO `pet_heart` VALUES (247, 1, 10, '2026-04-13', 2, '牛之心', '2026-04-13 11:49:33', 0);
INSERT INTO `pet_heart` VALUES (248, 1, 12, '2026-04-13', 1, '牛之心', '2026-04-13 11:50:54', 0);
INSERT INTO `pet_heart` VALUES (249, 1, 11, '2026-04-13', 2, '牛之心', '2026-04-13 11:51:59', 0);
INSERT INTO `pet_heart` VALUES (250, 1, 13, '2026-04-13', 1, '牛之心', '2026-04-13 11:56:31', 0);
INSERT INTO `pet_heart` VALUES (251, 1, 21, '2026-04-13', 2, '牛之心', '2026-04-13 12:00:44', 0);
INSERT INTO `pet_heart` VALUES (252, 1, 17, '2026-04-13', 2, '牛之心', '2026-04-13 12:01:58', 0);
INSERT INTO `pet_heart` VALUES (253, 1, 22, '2026-04-13', 1, '牛之心', '2026-04-13 12:05:30', 0);
INSERT INTO `pet_heart` VALUES (254, 1, 19, '2026-04-13', 1, '牛之心', '2026-04-13 23:45:44', 0);
INSERT INTO `pet_heart` VALUES (255, 1, 20, '2026-04-13', 1, '牛之心', '2026-04-13 23:46:14', 0);
INSERT INTO `pet_heart` VALUES (256, 1, 14, '2026-04-13', 1, '牛之心', '2026-04-13 23:46:28', 0);
INSERT INTO `pet_heart` VALUES (257, 1, 6, '2026-04-13', 1, '牛之心', '2026-04-13 23:46:35', 0);
INSERT INTO `pet_heart` VALUES (258, 1, 7, '2026-04-13', 1, '牛之心', '2026-04-13 23:46:39', 0);
INSERT INTO `pet_heart` VALUES (259, 1, 8, '2026-04-13', 1, '牛之心', '2026-04-13 23:46:42', 0);
INSERT INTO `pet_heart` VALUES (260, 1, 9, '2026-04-13', 1, '牛之心', '2026-04-13 23:46:45', 0);
INSERT INTO `pet_heart` VALUES (261, 1, 18, '2026-04-13', 1, '牛之心', '2026-04-13 23:49:37', 0);
INSERT INTO `pet_heart` VALUES (262, 1, 23, '2026-04-13', 1, '牛之心', '2026-04-13 23:52:18', 0);
INSERT INTO `pet_heart` VALUES (263, 1, 16, '2026-04-13', 1, '牛之心', '2026-04-13 23:54:50', 0);
INSERT INTO `pet_heart` VALUES (264, 1, 24, '2026-04-13', 1, '水豚之心', '2026-04-13 23:57:06', 0);
INSERT INTO `pet_heart` VALUES (265, 1, 1, '2026-04-14', 1, '牛之心', '2026-04-14 11:18:48', 0);
INSERT INTO `pet_heart` VALUES (266, 1, 6, '2026-04-14', 1, '牛之心', '2026-04-14 11:29:15', 0);
INSERT INTO `pet_heart` VALUES (267, 1, 7, '2026-04-14', 1, '牛之心', '2026-04-14 11:31:28', 0);
INSERT INTO `pet_heart` VALUES (268, 1, 8, '2026-04-14', 2, '牛之心', '2026-04-14 11:33:45', 0);
INSERT INTO `pet_heart` VALUES (269, 1, 10, '2026-04-14', 1, '牛之心', '2026-04-14 11:37:28', 0);
INSERT INTO `pet_heart` VALUES (270, 1, 12, '2026-04-14', 1, '牛之心', '2026-04-14 11:38:30', 0);
INSERT INTO `pet_heart` VALUES (271, 1, 11, '2026-04-14', 1, '牛之心', '2026-04-14 11:40:03', 0);
INSERT INTO `pet_heart` VALUES (272, 1, 14, '2026-04-14', 2, '牛之心', '2026-04-14 11:42:30', 0);
INSERT INTO `pet_heart` VALUES (273, 1, 13, '2026-04-14', 1, '牛之心', '2026-04-14 11:46:58', 0);
INSERT INTO `pet_heart` VALUES (274, 1, 19, '2026-04-14', 1, '牛之心', '2026-04-14 11:52:48', 0);
INSERT INTO `pet_heart` VALUES (275, 1, 18, '2026-04-14', 1, '牛之心', '2026-04-14 12:00:05', 0);
INSERT INTO `pet_heart` VALUES (276, 1, 23, '2026-04-14', 2, '牛之心', '2026-04-14 12:05:11', 0);
INSERT INTO `pet_heart` VALUES (277, 1, 15, '2026-04-14', 1, '牛之心', '2026-04-14 12:06:33', 0);
INSERT INTO `pet_heart` VALUES (278, 1, 16, '2026-04-14', 2, '牛之心', '2026-04-14 12:07:57', 0);
INSERT INTO `pet_heart` VALUES (279, 1, 3, '2026-04-14', 1, '牛之心', '2026-04-14 23:09:50', 0);
INSERT INTO `pet_heart` VALUES (280, 1, 2, '2026-04-14', 1, '牛之心', '2026-04-14 23:10:38', 0);
INSERT INTO `pet_heart` VALUES (281, 1, 20, '2026-04-14', 1, '牛之心', '2026-04-14 23:36:03', 0);
INSERT INTO `pet_heart` VALUES (282, 1, 17, '2026-04-14', 1, '牛之心', '2026-04-14 23:41:15', 0);
INSERT INTO `pet_heart` VALUES (283, 1, 22, '2026-04-14', 1, '牛之心', '2026-04-14 23:46:43', 0);
INSERT INTO `pet_heart` VALUES (284, 1, 1, '2026-04-15', 1, '牛之心', '2026-04-15 11:15:13', 0);
INSERT INTO `pet_heart` VALUES (285, 1, 4, '2026-04-15', 2, '牛之心', '2026-04-15 11:18:29', 0);
INSERT INTO `pet_heart` VALUES (286, 1, 5, '2026-04-15', 1, '牛之心', '2026-04-15 11:19:49', 0);
INSERT INTO `pet_heart` VALUES (287, 1, 10, '2026-04-15', 2, '牛之心', '2026-04-15 11:25:30', 0);
INSERT INTO `pet_heart` VALUES (288, 1, 13, '2026-04-15', 2, '牛之心', '2026-04-15 11:30:08', 0);
INSERT INTO `pet_heart` VALUES (289, 1, 19, '2026-04-15', 1, '牛之心', '2026-04-15 11:31:14', 0);
INSERT INTO `pet_heart` VALUES (290, 1, 23, '2026-04-15', 1, '牛之心', '2026-04-15 11:38:57', 0);
INSERT INTO `pet_heart` VALUES (291, 1, 15, '2026-04-15', 2, '牛之心', '2026-04-15 11:39:40', 0);
INSERT INTO `pet_heart` VALUES (292, 1, 24, '2026-04-15', 2, '水豚之心', '2026-04-15 11:42:48', 0);
INSERT INTO `pet_heart` VALUES (293, 1, 3, '2026-04-15', 1, '牛之心', '2026-04-15 23:14:25', 0);
INSERT INTO `pet_heart` VALUES (294, 1, 6, '2026-04-15', 1, '牛之心', '2026-04-15 23:28:13', 0);
INSERT INTO `pet_heart` VALUES (295, 1, 12, '2026-04-15', 1, '牛之心', '2026-04-15 23:37:10', 0);
INSERT INTO `pet_heart` VALUES (296, 1, 11, '2026-04-15', 1, '牛之心', '2026-04-15 23:38:22', 0);
INSERT INTO `pet_heart` VALUES (297, 1, 21, '2026-04-15', 1, '牛之心', '2026-04-15 23:46:20', 0);
INSERT INTO `pet_heart` VALUES (298, 1, 17, '2026-04-15', 1, '牛之心', '2026-04-15 23:47:14', 0);
INSERT INTO `pet_heart` VALUES (299, 1, 18, '2026-04-15', 1, '牛之心', '2026-04-15 23:48:11', 0);
INSERT INTO `pet_heart` VALUES (300, 1, 22, '2026-04-15', 1, '牛之心', '2026-04-15 23:49:06', 0);
INSERT INTO `pet_heart` VALUES (301, 1, 3, '2026-04-16', 1, '牛之心', '2026-04-16 11:39:30', 0);
INSERT INTO `pet_heart` VALUES (302, 1, 2, '2026-04-16', 1, '牛之心', '2026-04-16 11:40:43', 0);
INSERT INTO `pet_heart` VALUES (303, 1, 4, '2026-04-16', 2, '牛之心', '2026-04-16 11:42:04', 0);
INSERT INTO `pet_heart` VALUES (304, 1, 5, '2026-04-16', 1, '牛之心', '2026-04-16 11:43:12', 0);
INSERT INTO `pet_heart` VALUES (305, 1, 8, '2026-04-16', 2, '牛之心', '2026-04-16 11:47:16', 0);
INSERT INTO `pet_heart` VALUES (306, 1, 9, '2026-04-16', 2, '牛之心', '2026-04-16 11:48:43', 0);
INSERT INTO `pet_heart` VALUES (307, 1, 10, '2026-04-16', 2, '牛之心', '2026-04-16 11:50:00', 0);
INSERT INTO `pet_heart` VALUES (308, 1, 21, '2026-04-16', 1, '牛之心', '2026-04-16 12:02:19', 0);
INSERT INTO `pet_heart` VALUES (309, 1, 17, '2026-04-16', 1, '牛之心', '2026-04-16 12:03:58', 0);
INSERT INTO `pet_heart` VALUES (310, 1, 22, '2026-04-16', 1, '牛之心', '2026-04-16 12:07:37', 0);
INSERT INTO `pet_heart` VALUES (311, 1, 15, '2026-04-16', 1, '牛之心', '2026-04-16 12:10:38', 0);
INSERT INTO `pet_heart` VALUES (312, 1, 1, '2026-04-16', 1, '牛之心', '2026-04-16 22:54:14', 0);
INSERT INTO `pet_heart` VALUES (313, 1, 12, '2026-04-16', 1, '牛之心', '2026-04-16 23:04:44', 0);
INSERT INTO `pet_heart` VALUES (314, 1, 23, '2026-04-16', 1, '牛之心', '2026-04-16 23:25:55', 0);
INSERT INTO `pet_heart` VALUES (315, 1, 1, '2026-04-17', 2, '牛之心', '2026-04-17 11:04:36', 0);
INSERT INTO `pet_heart` VALUES (316, 1, 5, '2026-04-17', 2, '牛之心', '2026-04-17 11:10:30', 0);
INSERT INTO `pet_heart` VALUES (317, 1, 7, '2026-04-17', 1, '牛之心', '2026-04-17 11:13:07', 0);
INSERT INTO `pet_heart` VALUES (318, 1, 8, '2026-04-17', 1, '牛之心', '2026-04-17 11:14:32', 0);
INSERT INTO `pet_heart` VALUES (319, 1, 12, '2026-04-17', 1, '牛之心', '2026-04-17 11:18:21', 0);
INSERT INTO `pet_heart` VALUES (320, 1, 14, '2026-04-17', 1, '牛之心', '2026-04-17 11:25:42', 0);
INSERT INTO `pet_heart` VALUES (321, 1, 13, '2026-04-17', 1, '牛之心', '2026-04-17 11:28:10', 0);
INSERT INTO `pet_heart` VALUES (322, 1, 19, '2026-04-17', 2, '牛之心', '2026-04-17 11:29:53', 0);
INSERT INTO `pet_heart` VALUES (323, 1, 17, '2026-04-17', 1, '牛之心', '2026-04-17 11:34:30', 0);
INSERT INTO `pet_heart` VALUES (324, 1, 16, '2026-04-17', 1, '牛之心', '2026-04-17 11:42:08', 0);
INSERT INTO `pet_heart` VALUES (325, 1, 2, '2026-04-17', 1, '牛之心', '2026-04-17 22:56:20', 0);
INSERT INTO `pet_heart` VALUES (326, 1, 4, '2026-04-17', 1, '牛之心', '2026-04-17 22:57:39', 0);
INSERT INTO `pet_heart` VALUES (327, 1, 6, '2026-04-17', 1, '牛之心', '2026-04-17 22:59:56', 0);
INSERT INTO `pet_heart` VALUES (328, 1, 23, '2026-04-17', 1, '牛之心', '2026-04-17 23:21:57', 0);
INSERT INTO `pet_heart` VALUES (329, 1, 15, '2026-04-17', 1, '牛之心', '2026-04-17 23:22:56', 0);
INSERT INTO `pet_heart` VALUES (330, 1, 1, '2026-04-18', 1, '牛之心', '2026-04-18 11:18:13', 0);
INSERT INTO `pet_heart` VALUES (331, 1, 3, '2026-04-18', 2, '牛之心', '2026-04-18 11:20:39', 0);
INSERT INTO `pet_heart` VALUES (332, 1, 6, '2026-04-18', 2, '牛之心', '2026-04-18 11:26:06', 0);
INSERT INTO `pet_heart` VALUES (333, 1, 7, '2026-04-18', 2, '牛之心', '2026-04-18 11:27:32', 0);
INSERT INTO `pet_heart` VALUES (334, 1, 9, '2026-04-18', 1, '牛之心', '2026-04-18 11:29:44', 0);
INSERT INTO `pet_heart` VALUES (335, 1, 12, '2026-04-18', 2, '牛之心', '2026-04-18 11:32:04', 0);
INSERT INTO `pet_heart` VALUES (336, 1, 11, '2026-04-18', 2, '牛之心', '2026-04-18 11:33:23', 0);
INSERT INTO `pet_heart` VALUES (337, 1, 14, '2026-04-18', 2, '牛之心', '2026-04-18 11:35:11', 0);
INSERT INTO `pet_heart` VALUES (338, 1, 13, '2026-04-18', 2, '牛之心', '2026-04-18 11:36:14', 0);
INSERT INTO `pet_heart` VALUES (339, 1, 21, '2026-04-18', 1, '牛之心', '2026-04-18 11:39:23', 0);
INSERT INTO `pet_heart` VALUES (340, 1, 18, '2026-04-18', 2, '牛之心', '2026-04-18 11:42:03', 0);
INSERT INTO `pet_heart` VALUES (341, 1, 22, '2026-04-18', 2, '牛之心', '2026-04-18 11:43:11', 0);
INSERT INTO `pet_heart` VALUES (342, 1, 2, '2026-04-18', 1, '牛之心', '2026-04-18 23:03:46', 0);
INSERT INTO `pet_heart` VALUES (343, 1, 4, '2026-04-18', 1, '牛之心', '2026-04-18 23:04:44', 0);
INSERT INTO `pet_heart` VALUES (344, 1, 5, '2026-04-18', 1, '牛之心', '2026-04-18 23:06:14', 0);
INSERT INTO `pet_heart` VALUES (345, 1, 8, '2026-04-18', 1, '牛之心', '2026-04-18 23:09:45', 0);
INSERT INTO `pet_heart` VALUES (346, 1, 10, '2026-04-18', 1, '牛之心', '2026-04-18 23:12:00', 0);
INSERT INTO `pet_heart` VALUES (347, 1, 19, '2026-04-18', 1, '牛之心', '2026-04-18 23:18:32', 0);
INSERT INTO `pet_heart` VALUES (348, 1, 20, '2026-04-18', 1, '牛之心', '2026-04-18 23:19:38', 0);
INSERT INTO `pet_heart` VALUES (349, 1, 17, '2026-04-18', 1, '牛之心', '2026-04-18 23:21:35', 0);
INSERT INTO `pet_heart` VALUES (350, 1, 15, '2026-04-18', 1, '牛之心', '2026-04-18 23:25:26', 0);
INSERT INTO `pet_heart` VALUES (351, 1, 1, '2026-04-19', 1, '牛之心', '2026-04-19 11:10:44', 0);
INSERT INTO `pet_heart` VALUES (352, 1, 2, '2026-04-19', 2, '牛之心', '2026-04-19 11:10:48', 0);
INSERT INTO `pet_heart` VALUES (353, 1, 10, '2026-04-19', 1, '牛之心', '2026-04-19 11:21:36', 0);
INSERT INTO `pet_heart` VALUES (354, 1, 12, '2026-04-19', 2, '牛之心', '2026-04-19 11:21:39', 0);
INSERT INTO `pet_heart` VALUES (355, 1, 19, '2026-04-19', 2, '牛之心', '2026-04-19 11:26:54', 0);
INSERT INTO `pet_heart` VALUES (356, 1, 14, '2026-04-19', 1, '牛之心', '2026-04-19 11:26:57', 0);
INSERT INTO `pet_heart` VALUES (357, 1, 20, '2026-04-19', 1, '牛之心', '2026-04-19 11:28:05', 0);
INSERT INTO `pet_heart` VALUES (358, 1, 17, '2026-04-19', 1, '牛之心', '2026-04-19 11:30:19', 0);
INSERT INTO `pet_heart` VALUES (359, 1, 18, '2026-04-19', 1, '牛之心', '2026-04-19 11:31:34', 0);
INSERT INTO `pet_heart` VALUES (360, 1, 22, '2026-04-19', 1, '牛之心', '2026-04-19 11:32:56', 0);
INSERT INTO `pet_heart` VALUES (361, 1, 23, '2026-04-19', 1, '牛之心', '2026-04-19 11:35:21', 0);
INSERT INTO `pet_heart` VALUES (362, 1, 5, '2026-04-19', 1, '牛之心', '2026-04-19 22:46:28', 0);
INSERT INTO `pet_heart` VALUES (363, 1, 7, '2026-04-19', 1, '牛之心', '2026-04-19 22:48:19', 0);
INSERT INTO `pet_heart` VALUES (364, 1, 13, '2026-04-19', 1, '牛之心', '2026-04-19 22:54:41', 0);
INSERT INTO `pet_heart` VALUES (365, 1, 1, '2026-04-20', 2, '牛之心', '2026-04-20 11:54:30', 0);
INSERT INTO `pet_heart` VALUES (366, 1, 6, '2026-04-20', 1, '牛之心', '2026-04-20 12:01:56', 0);
INSERT INTO `pet_heart` VALUES (367, 1, 9, '2026-04-20', 1, '牛之心', '2026-04-20 12:05:17', 0);
INSERT INTO `pet_heart` VALUES (368, 1, 10, '2026-04-20', 2, '牛之心', '2026-04-20 12:06:33', 0);
INSERT INTO `pet_heart` VALUES (369, 1, 11, '2026-04-20', 1, '牛之心', '2026-04-20 12:08:41', 0);
INSERT INTO `pet_heart` VALUES (370, 1, 14, '2026-04-20', 1, '牛之心', '2026-04-20 12:10:17', 0);
INSERT INTO `pet_heart` VALUES (371, 1, 13, '2026-04-20', 1, '牛之心', '2026-04-20 12:11:15', 0);
INSERT INTO `pet_heart` VALUES (372, 1, 17, '2026-04-20', 1, '牛之心', '2026-04-20 12:16:37', 0);
INSERT INTO `pet_heart` VALUES (373, 1, 23, '2026-04-20', 1, '牛之心', '2026-04-20 12:20:45', 0);
INSERT INTO `pet_heart` VALUES (374, 1, 15, '2026-04-20', 2, '牛之心', '2026-04-20 12:21:59', 0);
INSERT INTO `pet_heart` VALUES (375, 1, 24, '2026-04-20', 1, '水豚之心', '2026-04-20 12:28:48', 0);
INSERT INTO `pet_heart` VALUES (376, 1, 7, '2026-04-20', 1, '牛之心', '2026-04-20 23:10:48', 0);
INSERT INTO `pet_heart` VALUES (377, 1, 5, '2026-04-20', 1, '牛之心', '2026-04-20 23:10:51', 0);
INSERT INTO `pet_heart` VALUES (378, 1, 18, '2026-04-20', 1, '牛之心', '2026-04-20 23:26:25', 0);
INSERT INTO `pet_heart` VALUES (379, 1, 3, '2026-04-21', 1, '牛之心', '2026-04-21 10:56:44', 0);
INSERT INTO `pet_heart` VALUES (380, 1, 5, '2026-04-21', 2, '牛之心', '2026-04-21 11:00:33', 0);
INSERT INTO `pet_heart` VALUES (381, 1, 9, '2026-04-21', 1, '牛之心', '2026-04-21 11:05:13', 0);
INSERT INTO `pet_heart` VALUES (382, 1, 11, '2026-04-21', 1, '牛之心', '2026-04-21 11:08:26', 0);
INSERT INTO `pet_heart` VALUES (383, 1, 13, '2026-04-21', 1, '牛之心', '2026-04-21 11:11:42', 0);
INSERT INTO `pet_heart` VALUES (384, 1, 20, '2026-04-21', 2, '牛之心', '2026-04-21 11:14:03', 0);
INSERT INTO `pet_heart` VALUES (385, 1, 21, '2026-04-21', 2, '牛之心', '2026-04-21 11:14:54', 0);
INSERT INTO `pet_heart` VALUES (386, 1, 22, '2026-04-21', 2, '牛之心', '2026-04-21 11:19:37', 0);
INSERT INTO `pet_heart` VALUES (387, 1, 23, '2026-04-21', 2, '牛之心', '2026-04-21 11:21:04', 0);
INSERT INTO `pet_heart` VALUES (390, 1, 1, '2026-04-21', 1, '牛之心', '2026-04-21 22:47:29', 0);
INSERT INTO `pet_heart` VALUES (391, 1, 2, '2026-04-21', 1, '牛之心', '2026-04-21 22:49:21', 0);
INSERT INTO `pet_heart` VALUES (392, 1, 6, '2026-04-21', 1, '牛之心', '2026-04-21 22:52:06', 0);
INSERT INTO `pet_heart` VALUES (393, 1, 7, '2026-04-21', 1, '牛之心', '2026-04-21 22:53:08', 0);
INSERT INTO `pet_heart` VALUES (394, 1, 8, '2026-04-21', 1, '牛之心', '2026-04-21 22:54:10', 0);
INSERT INTO `pet_heart` VALUES (395, 1, 12, '2026-04-21', 1, '牛之心', '2026-04-21 22:57:07', 0);
INSERT INTO `pet_heart` VALUES (396, 1, 19, '2026-04-21', 1, '牛之心', '2026-04-21 23:03:50', 0);
INSERT INTO `pet_heart` VALUES (397, 1, 17, '2026-04-21', 1, '牛之心', '2026-04-21 23:06:31', 0);
INSERT INTO `pet_heart` VALUES (398, 1, 16, '2026-04-21', 1, '牛之心', '2026-04-21 23:11:29', 0);
INSERT INTO `pet_heart` VALUES (399, 1, 1, '2026-04-22', 2, '牛之心', '2026-04-22 12:18:00', 0);
INSERT INTO `pet_heart` VALUES (400, 1, 3, '2026-04-22', 1, '牛之心', '2026-04-22 12:19:45', 0);
INSERT INTO `pet_heart` VALUES (401, 1, 2, '2026-04-22', 2, '牛之心', '2026-04-22 12:23:06', 0);
INSERT INTO `pet_heart` VALUES (402, 1, 8, '2026-04-22', 2, '牛之心', '2026-04-22 12:49:52', 0);
INSERT INTO `pet_heart` VALUES (403, 1, 12, '2026-04-22', 1, '牛之心', '2026-04-22 12:53:22', 0);
INSERT INTO `pet_heart` VALUES (404, 1, 11, '2026-04-22', 1, '牛之心', '2026-04-22 12:54:42', 0);
INSERT INTO `pet_heart` VALUES (405, 1, 14, '2026-04-22', 1, '牛之心', '2026-04-22 12:56:12', 0);
INSERT INTO `pet_heart` VALUES (406, 1, 19, '2026-04-22', 1, '牛之心', '2026-04-22 12:58:40', 0);
INSERT INTO `pet_heart` VALUES (407, 1, 20, '2026-04-22', 1, '牛之心', '2026-04-22 12:59:56', 0);
INSERT INTO `pet_heart` VALUES (408, 1, 18, '2026-04-22', 1, '牛之心', '2026-04-22 13:04:16', 0);
INSERT INTO `pet_heart` VALUES (409, 1, 22, '2026-04-22', 1, '牛之心', '2026-04-22 13:05:36', 0);
INSERT INTO `pet_heart` VALUES (410, 1, 23, '2026-04-22', 2, '牛之心', '2026-04-22 13:07:05', 0);
INSERT INTO `pet_heart` VALUES (411, 1, 16, '2026-04-22', 2, '牛之心', '2026-04-22 13:09:33', 0);
INSERT INTO `pet_heart` VALUES (412, 1, 5, '2026-04-22', 1, '牛之心', '2026-04-22 22:57:31', 0);
INSERT INTO `pet_heart` VALUES (413, 1, 10, '2026-04-22', 1, '牛之心', '2026-04-22 23:03:47', 0);
INSERT INTO `pet_heart` VALUES (414, 1, 15, '2026-04-22', 1, '牛之心', '2026-04-22 23:21:42', 0);
INSERT INTO `pet_heart` VALUES (415, 1, 1, '2026-04-23', 1, '牛之心', '2026-04-23 12:30:43', 0);
INSERT INTO `pet_heart` VALUES (416, 1, 4, '2026-04-23', 2, '牛之心', '2026-04-23 12:36:58', 0);
INSERT INTO `pet_heart` VALUES (417, 1, 10, '2026-04-23', 1, '牛之心', '2026-04-23 12:44:31', 0);
INSERT INTO `pet_heart` VALUES (418, 1, 12, '2026-04-23', 2, '牛之心', '2026-04-23 12:45:32', 0);
INSERT INTO `pet_heart` VALUES (419, 1, 14, '2026-04-23', 1, '牛之心', '2026-04-23 12:48:23', 0);
INSERT INTO `pet_heart` VALUES (420, 1, 13, '2026-04-23', 2, '牛之心', '2026-04-23 12:49:26', 0);
INSERT INTO `pet_heart` VALUES (421, 1, 17, '2026-04-23', 2, '牛之心', '2026-04-23 12:56:52', 0);
INSERT INTO `pet_heart` VALUES (422, 1, 18, '2026-04-23', 2, '牛之心', '2026-04-23 12:57:32', 0);
INSERT INTO `pet_heart` VALUES (423, 1, 22, '2026-04-23', 1, '牛之心', '2026-04-23 12:59:21', 0);
INSERT INTO `pet_heart` VALUES (424, 1, 16, '2026-04-23', 1, '牛之心', '2026-04-23 13:13:42', 0);
INSERT INTO `pet_heart` VALUES (425, 1, 24, '2026-04-23', 1, '水豚之心', '2026-04-23 13:13:52', 0);
INSERT INTO `pet_heart` VALUES (426, 1, 6, '2026-04-23', 1, '牛之心', '2026-04-23 22:55:35', 0);
INSERT INTO `pet_heart` VALUES (427, 1, 23, '2026-04-23', 1, '牛之心', '2026-04-23 23:08:48', 0);
INSERT INTO `pet_heart` VALUES (428, 1, 1, '2026-04-24', 1, '牛之心', '2026-04-24 11:09:18', 0);
INSERT INTO `pet_heart` VALUES (429, 1, 3, '2026-04-24', 2, '牛之心', '2026-04-24 11:10:51', 0);
INSERT INTO `pet_heart` VALUES (430, 1, 2, '2026-04-24', 2, '牛之心', '2026-04-24 11:12:27', 0);
INSERT INTO `pet_heart` VALUES (431, 1, 5, '2026-04-24', 1, '牛之心', '2026-04-24 11:14:49', 0);
INSERT INTO `pet_heart` VALUES (432, 1, 6, '2026-04-24', 1, '牛之心', '2026-04-24 11:15:51', 0);
INSERT INTO `pet_heart` VALUES (433, 1, 7, '2026-04-24', 2, '牛之心', '2026-04-24 11:17:09', 0);
INSERT INTO `pet_heart` VALUES (434, 1, 8, '2026-04-24', 2, '牛之心', '2026-04-24 11:18:24', 0);
INSERT INTO `pet_heart` VALUES (435, 1, 9, '2026-04-24', 2, '牛之心', '2026-04-24 11:19:38', 0);
INSERT INTO `pet_heart` VALUES (436, 1, 12, '2026-04-24', 2, '牛之心', '2026-04-24 11:21:56', 0);
INSERT INTO `pet_heart` VALUES (437, 1, 14, '2026-04-24', 2, '牛之心', '2026-04-24 11:25:29', 0);
INSERT INTO `pet_heart` VALUES (438, 1, 20, '2026-04-24', 2, '牛之心', '2026-04-24 11:29:49', 0);
INSERT INTO `pet_heart` VALUES (439, 1, 17, '2026-04-24', 1, '牛之心', '2026-04-24 11:32:49', 0);
INSERT INTO `pet_heart` VALUES (440, 1, 22, '2026-04-24', 1, '牛之心', '2026-04-24 11:36:04', 0);
INSERT INTO `pet_heart` VALUES (441, 1, 23, '2026-04-24', 1, '牛之心', '2026-04-24 11:37:23', 0);
INSERT INTO `pet_heart` VALUES (442, 1, 15, '2026-04-24', 1, '牛之心', '2026-04-24 11:38:42', 0);
INSERT INTO `pet_heart` VALUES (443, 1, 16, '2026-04-24', 2, '牛之心', '2026-04-24 11:41:11', 0);
INSERT INTO `pet_heart` VALUES (444, 1, 13, '2026-04-24', 1, '牛之心', '2026-04-24 22:56:55', 0);
INSERT INTO `pet_heart` VALUES (445, 1, 4, '2026-04-24', 1, '牛之心', '2026-04-24 23:14:17', 0);
INSERT INTO `pet_heart` VALUES (446, 1, 1, '2026-04-25', 1, '牛之心', '2026-04-25 11:10:39', 0);
INSERT INTO `pet_heart` VALUES (447, 1, 24, '2026-04-25', 2, '水豚之心', '2026-04-25 11:10:51', 0);
INSERT INTO `pet_heart` VALUES (448, 1, 3, '2026-04-25', 2, '牛之心', '2026-04-25 11:12:22', 0);
INSERT INTO `pet_heart` VALUES (451, 1, 2, '2026-04-25', 2, '牛之心', '2026-04-25 11:13:38', 0);
INSERT INTO `pet_heart` VALUES (452, 1, 5, '2026-04-25', 1, '牛之心', '2026-04-25 11:21:02', 0);
INSERT INTO `pet_heart` VALUES (453, 1, 7, '2026-04-25', 1, '牛之心', '2026-04-25 11:23:13', 0);
INSERT INTO `pet_heart` VALUES (454, 1, 11, '2026-04-25', 1, '牛之心', '2026-04-25 11:29:28', 0);
INSERT INTO `pet_heart` VALUES (455, 1, 19, '2026-04-25', 1, '牛之心', '2026-04-25 11:35:01', 0);
INSERT INTO `pet_heart` VALUES (456, 1, 10, '2026-04-25', 2, '牛之心', '2026-04-25 11:35:12', 0);
INSERT INTO `pet_heart` VALUES (457, 1, 20, '2026-04-25', 1, '牛之心', '2026-04-25 11:36:16', 0);
INSERT INTO `pet_heart` VALUES (458, 1, 22, '2026-04-25', 1, '牛之心', '2026-04-25 11:41:33', 0);
INSERT INTO `pet_heart` VALUES (459, 1, 23, '2026-04-25', 1, '牛之心', '2026-04-25 11:42:53', 0);
INSERT INTO `pet_heart` VALUES (460, 1, 15, '2026-04-25', 1, '牛之心', '2026-04-25 11:44:24', 0);
INSERT INTO `pet_heart` VALUES (461, 1, 6, '2026-04-25', 1, '牛之心', '2026-04-25 22:57:07', 0);
INSERT INTO `pet_heart` VALUES (462, 1, 8, '2026-04-25', 1, '牛之心', '2026-04-25 23:00:17', 0);
INSERT INTO `pet_heart` VALUES (463, 1, 9, '2026-04-25', 1, '牛之心', '2026-04-25 23:01:08', 0);
INSERT INTO `pet_heart` VALUES (464, 1, 12, '2026-04-25', 1, '牛之心', '2026-04-25 23:04:44', 0);
INSERT INTO `pet_heart` VALUES (465, 1, 17, '2026-04-25', 1, '牛之心', '2026-04-25 23:10:13', 0);
INSERT INTO `pet_heart` VALUES (466, 1, 21, '2026-04-25', 1, '牛之心', '2026-04-25 23:15:56', 0);
INSERT INTO `pet_heart` VALUES (467, 1, 14, '2026-04-25', 1, '牛之心', '2026-04-25 23:18:34', 0);
INSERT INTO `pet_heart` VALUES (468, 1, 4, '2026-04-26', 1, '牛之心', '2026-04-26 11:07:37', 0);
INSERT INTO `pet_heart` VALUES (469, 1, 5, '2026-04-26', 2, '牛之心', '2026-04-26 11:08:43', 0);
INSERT INTO `pet_heart` VALUES (470, 1, 6, '2026-04-26', 2, '牛之心', '2026-04-26 11:11:22', 0);
INSERT INTO `pet_heart` VALUES (471, 1, 12, '2026-04-26', 1, '牛之心', '2026-04-26 11:16:54', 0);
INSERT INTO `pet_heart` VALUES (472, 1, 13, '2026-04-26', 2, '牛之心', '2026-04-26 11:20:46', 0);
INSERT INTO `pet_heart` VALUES (473, 1, 19, '2026-04-26', 2, '牛之心', '2026-04-26 11:22:10', 0);
INSERT INTO `pet_heart` VALUES (474, 1, 21, '2026-04-26', 1, '牛之心', '2026-04-26 11:24:30', 0);
INSERT INTO `pet_heart` VALUES (475, 1, 24, '2026-04-26', 2, '水豚之心', '2026-04-26 11:26:00', 0);
INSERT INTO `pet_heart` VALUES (476, 1, 18, '2026-04-26', 2, '牛之心', '2026-04-26 11:26:47', 0);
INSERT INTO `pet_heart` VALUES (477, 1, 17, '2026-04-26', 1, '牛之心', '2026-04-26 11:26:50', 0);
INSERT INTO `pet_heart` VALUES (478, 1, 1, '2026-04-26', 1, '牛之心', '2026-04-26 23:21:04', 0);
INSERT INTO `pet_heart` VALUES (479, 1, 3, '2026-04-26', 1, '牛之心', '2026-04-26 23:21:58', 0);
INSERT INTO `pet_heart` VALUES (480, 1, 10, '2026-04-26', 1, '牛之心', '2026-04-26 23:31:20', 0);
INSERT INTO `pet_heart` VALUES (481, 1, 14, '2026-04-26', 1, '牛之心', '2026-04-26 23:34:09', 0);
INSERT INTO `pet_heart` VALUES (482, 1, 22, '2026-04-26', 1, '牛之心', '2026-04-26 23:41:29', 0);
INSERT INTO `pet_heart` VALUES (483, 1, 15, '2026-04-26', 1, '牛之心', '2026-04-26 23:43:19', 0);
INSERT INTO `pet_heart` VALUES (484, 1, 1, '2026-04-27', 1, '牛之心', '2026-04-27 10:57:29', 0);
INSERT INTO `pet_heart` VALUES (485, 1, 24, '2026-04-27', 2, '水豚之心', '2026-04-27 10:57:39', 0);
INSERT INTO `pet_heart` VALUES (486, 1, 3, '2026-04-27', 2, '牛之心', '2026-04-27 10:58:32', 0);
INSERT INTO `pet_heart` VALUES (487, 1, 2, '2026-04-27', 2, '牛之心', '2026-04-27 10:59:32', 0);
INSERT INTO `pet_heart` VALUES (488, 1, 7, '2026-04-27', 2, '牛之心', '2026-04-27 11:04:32', 0);
INSERT INTO `pet_heart` VALUES (489, 1, 9, '2026-04-27', 1, '牛之心', '2026-04-27 11:06:34', 0);
INSERT INTO `pet_heart` VALUES (490, 1, 11, '2026-04-27', 2, '牛之心', '2026-04-27 11:10:31', 0);
INSERT INTO `pet_heart` VALUES (491, 1, 14, '2026-04-27', 1, '牛之心', '2026-04-27 11:13:17', 0);
INSERT INTO `pet_heart` VALUES (492, 1, 13, '2026-04-27', 1, '牛之心', '2026-04-27 11:14:50', 0);
INSERT INTO `pet_heart` VALUES (493, 1, 20, '2026-04-27', 1, '牛之心', '2026-04-27 11:17:47', 0);
INSERT INTO `pet_heart` VALUES (494, 1, 21, '2026-04-27', 2, '牛之心', '2026-04-27 11:18:50', 0);
INSERT INTO `pet_heart` VALUES (495, 1, 23, '2026-04-27', 2, '牛之心', '2026-04-27 11:24:19', 0);
INSERT INTO `pet_heart` VALUES (496, 1, 16, '2026-04-27', 2, '牛之心', '2026-04-27 11:27:17', 0);
INSERT INTO `pet_heart` VALUES (497, 1, 8, '2026-04-27', 1, '牛之心', '2026-04-27 22:56:19', 0);
INSERT INTO `pet_heart` VALUES (498, 1, 10, '2026-04-27', 1, '牛之心', '2026-04-27 22:59:58', 0);
INSERT INTO `pet_heart` VALUES (499, 1, 22, '2026-04-27', 1, '牛之心', '2026-04-27 23:15:17', 0);
INSERT INTO `pet_heart` VALUES (500, 1, 1, '2026-04-28', 1, '牛之心', '2026-04-28 10:53:37', 0);
INSERT INTO `pet_heart` VALUES (501, 1, 6, '2026-04-28', 2, '牛之心', '2026-04-28 11:02:00', 0);
INSERT INTO `pet_heart` VALUES (502, 1, 7, '2026-04-28', 1, '牛之心', '2026-04-28 11:03:57', 0);
INSERT INTO `pet_heart` VALUES (503, 1, 24, '2026-04-28', 1, '水豚之心', '2026-04-28 11:04:06', 0);
INSERT INTO `pet_heart` VALUES (504, 1, 8, '2026-04-28', 1, '牛之心', '2026-04-28 11:05:01', 0);
INSERT INTO `pet_heart` VALUES (505, 1, 9, '2026-04-28', 2, '牛之心', '2026-04-28 11:06:22', 0);
INSERT INTO `pet_heart` VALUES (506, 1, 12, '2026-04-28', 2, '牛之心', '2026-04-28 11:08:34', 0);
INSERT INTO `pet_heart` VALUES (507, 1, 14, '2026-04-28', 1, '牛之心', '2026-04-28 11:10:58', 0);
INSERT INTO `pet_heart` VALUES (508, 1, 13, '2026-04-28', 1, '牛之心', '2026-04-28 11:12:31', 0);
INSERT INTO `pet_heart` VALUES (509, 1, 19, '2026-04-28', 1, '牛之心', '2026-04-28 11:13:40', 0);
INSERT INTO `pet_heart` VALUES (510, 1, 20, '2026-04-28', 2, '牛之心', '2026-04-28 11:14:46', 0);
INSERT INTO `pet_heart` VALUES (511, 1, 21, '2026-04-28', 1, '牛之心', '2026-04-28 11:15:51', 0);
INSERT INTO `pet_heart` VALUES (512, 1, 17, '2026-04-28', 2, '牛之心', '2026-04-28 11:17:14', 0);
INSERT INTO `pet_heart` VALUES (513, 1, 23, '2026-04-28', 2, '牛之心', '2026-04-28 11:21:24', 0);
INSERT INTO `pet_heart` VALUES (514, 1, 16, '2026-04-28', 2, '牛之心', '2026-04-28 11:23:44', 0);
INSERT INTO `pet_heart` VALUES (515, 1, 10, '2026-04-28', 1, '牛之心', '2026-04-28 23:08:13', 0);
INSERT INTO `pet_heart` VALUES (516, 1, 22, '2026-04-28', 1, '牛之心', '2026-04-28 23:18:52', 0);
INSERT INTO `pet_heart` VALUES (517, 1, 15, '2026-04-28', 1, '牛之心', '2026-04-28 23:20:46', 0);
INSERT INTO `pet_heart` VALUES (518, 1, 1, '2026-04-29', 1, '牛之心', '2026-04-29 11:05:53', 0);
INSERT INTO `pet_heart` VALUES (519, 1, 3, '2026-04-29', 2, '牛之心', '2026-04-29 11:07:10', 0);
INSERT INTO `pet_heart` VALUES (520, 1, 2, '2026-04-29', 2, '牛之心', '2026-04-29 11:09:37', 0);
INSERT INTO `pet_heart` VALUES (521, 1, 4, '2026-04-29', 2, '牛之心', '2026-04-29 11:10:41', 0);
INSERT INTO `pet_heart` VALUES (522, 1, 5, '2026-04-29', 1, '牛之心', '2026-04-29 11:11:57', 0);
INSERT INTO `pet_heart` VALUES (523, 1, 6, '2026-04-29', 1, '牛之心', '2026-04-29 11:13:02', 0);
INSERT INTO `pet_heart` VALUES (524, 1, 10, '2026-04-29', 1, '牛之心', '2026-04-29 11:18:03', 0);
INSERT INTO `pet_heart` VALUES (525, 1, 12, '2026-04-29', 2, '牛之心', '2026-04-29 11:19:29', 0);
INSERT INTO `pet_heart` VALUES (526, 1, 11, '2026-04-29', 2, '牛之心', '2026-04-29 11:20:29', 0);
INSERT INTO `pet_heart` VALUES (527, 1, 19, '2026-04-29', 2, '牛之心', '2026-04-29 11:24:43', 0);
INSERT INTO `pet_heart` VALUES (528, 1, 17, '2026-04-29', 1, '牛之心', '2026-04-29 11:29:54', 0);
INSERT INTO `pet_heart` VALUES (529, 1, 22, '2026-04-29', 1, '牛之心', '2026-04-29 11:31:00', 0);
INSERT INTO `pet_heart` VALUES (530, 1, 9, '2026-04-29', 1, '牛之心', '2026-04-29 23:02:02', 0);
INSERT INTO `pet_heart` VALUES (531, 1, 20, '2026-04-29', 1, '牛之心', '2026-04-29 23:09:28', 0);
INSERT INTO `pet_heart` VALUES (532, 1, 21, '2026-04-29', 1, '牛之心', '2026-04-29 23:10:29', 0);
INSERT INTO `pet_heart` VALUES (533, 1, 23, '2026-04-29', 1, '牛之心', '2026-04-29 23:14:50', 0);
INSERT INTO `pet_heart` VALUES (534, 1, 24, '2026-04-29', 1, '水豚之心', '2026-04-29 23:16:53', 0);
INSERT INTO `pet_heart` VALUES (535, 1, 1, '2026-04-30', 2, '牛之心', '2026-04-30 11:26:46', 0);
INSERT INTO `pet_heart` VALUES (536, 1, 7, '2026-04-30', 1, '牛之心', '2026-04-30 11:34:51', 0);
INSERT INTO `pet_heart` VALUES (537, 1, 8, '2026-04-30', 2, '牛之心', '2026-04-30 11:35:53', 0);
INSERT INTO `pet_heart` VALUES (538, 1, 10, '2026-04-30', 2, '牛之心', '2026-04-30 11:38:23', 0);
INSERT INTO `pet_heart` VALUES (539, 1, 14, '2026-04-30', 1, '牛之心', '2026-04-30 11:42:28', 0);
INSERT INTO `pet_heart` VALUES (540, 1, 20, '2026-04-30', 2, '牛之心', '2026-04-30 11:46:46', 0);
INSERT INTO `pet_heart` VALUES (541, 1, 21, '2026-04-30', 2, '牛之心', '2026-04-30 11:48:14', 0);
INSERT INTO `pet_heart` VALUES (542, 1, 17, '2026-04-30', 2, '牛之心', '2026-04-30 11:51:24', 0);
INSERT INTO `pet_heart` VALUES (543, 1, 23, '2026-04-30', 1, '牛之心', '2026-04-30 11:54:04', 0);
INSERT INTO `pet_heart` VALUES (544, 1, 15, '2026-04-30', 1, '牛之心', '2026-04-30 11:55:20', 0);
INSERT INTO `pet_heart` VALUES (545, 1, 24, '2026-04-30', 1, '水豚之心', '2026-04-30 11:58:11', 0);
INSERT INTO `pet_heart` VALUES (546, 1, 3, '2026-04-30', 1, '牛之心', '2026-04-30 22:57:40', 0);
INSERT INTO `pet_heart` VALUES (547, 1, 2, '2026-04-30', 1, '牛之心', '2026-04-30 22:58:46', 0);
INSERT INTO `pet_heart` VALUES (548, 1, 4, '2026-04-30', 1, '牛之心', '2026-04-30 23:00:21', 0);
INSERT INTO `pet_heart` VALUES (549, 1, 5, '2026-04-30', 1, '牛之心', '2026-04-30 23:01:22', 0);
INSERT INTO `pet_heart` VALUES (550, 1, 9, '2026-04-30', 1, '牛之心', '2026-04-30 23:06:00', 0);
INSERT INTO `pet_heart` VALUES (551, 1, 19, '2026-04-30', 1, '牛之心', '2026-04-30 23:14:33', 0);
INSERT INTO `pet_heart` VALUES (552, 1, 18, '2026-04-30', 1, '牛之心', '2026-04-30 23:18:14', 0);
INSERT INTO `pet_heart` VALUES (553, 1, 1, '2026-05-01', 1, '牛之心', '2026-05-01 11:26:51', 0);
INSERT INTO `pet_heart` VALUES (554, 1, 2, '2026-05-01', 1, '牛之心', '2026-05-01 11:34:40', 0);
INSERT INTO `pet_heart` VALUES (555, 1, 3, '2026-05-01', 1, '牛之心', '2026-05-01 11:34:43', 0);
INSERT INTO `pet_heart` VALUES (556, 1, 4, '2026-05-01', 2, '牛之心', '2026-05-01 11:34:47', 0);
INSERT INTO `pet_heart` VALUES (557, 1, 5, '2026-05-01', 2, '牛之心', '2026-05-01 11:37:50', 0);
INSERT INTO `pet_heart` VALUES (558, 1, 10, '2026-05-01', 1, '牛之心', '2026-05-01 11:44:57', 0);
INSERT INTO `pet_heart` VALUES (559, 1, 12, '2026-05-01', 2, '牛之心', '2026-05-01 11:47:28', 0);
INSERT INTO `pet_heart` VALUES (560, 1, 11, '2026-05-01', 1, '牛之心', '2026-05-01 11:48:06', 0);
INSERT INTO `pet_heart` VALUES (561, 1, 21, '2026-05-01', 2, '牛之心', '2026-05-01 12:22:25', 0);
INSERT INTO `pet_heart` VALUES (562, 1, 18, '2026-05-01', 2, '牛之心', '2026-05-01 12:26:50', 0);
INSERT INTO `pet_heart` VALUES (563, 1, 16, '2026-05-01', 1, '牛之心', '2026-05-01 12:36:25', 0);
INSERT INTO `pet_heart` VALUES (564, 1, 6, '2026-05-01', 1, '牛之心', '2026-05-01 23:11:44', 0);
INSERT INTO `pet_heart` VALUES (565, 1, 23, '2026-05-01', 1, '牛之心', '2026-05-01 23:25:04', 0);
INSERT INTO `pet_heart` VALUES (566, 1, 17, '2026-05-01', 1, '牛之心', '2026-05-01 23:27:12', 0);
INSERT INTO `pet_heart` VALUES (567, 1, 22, '2026-05-01', 1, '牛之心', '2026-05-01 23:28:04', 0);
INSERT INTO `pet_heart` VALUES (568, 1, 19, '2026-05-01', 1, '牛之心', '2026-05-01 23:29:12', 0);
INSERT INTO `pet_heart` VALUES (569, 1, 13, '2026-05-01', 1, '牛之心', '2026-05-01 23:32:40', 0);
INSERT INTO `pet_heart` VALUES (570, 1, 24, '2026-05-01', 1, '水豚之心', '2026-05-01 23:32:47', 0);
INSERT INTO `pet_heart` VALUES (571, 1, 2, '2026-05-02', 1, '牛之心', '2026-05-02 10:59:35', 0);
INSERT INTO `pet_heart` VALUES (572, 1, 4, '2026-05-02', 2, '牛之心', '2026-05-02 11:00:43', 0);
INSERT INTO `pet_heart` VALUES (573, 1, 5, '2026-05-02', 2, '牛之心', '2026-05-02 11:01:50', 0);
INSERT INTO `pet_heart` VALUES (574, 1, 12, '2026-05-02', 1, '牛之心', '2026-05-02 11:12:15', 0);
INSERT INTO `pet_heart` VALUES (575, 1, 13, '2026-05-02', 1, '牛之心', '2026-05-02 11:18:40', 0);
INSERT INTO `pet_heart` VALUES (576, 1, 24, '2026-05-02', 2, '水豚之心', '2026-05-02 11:42:54', 0);
INSERT INTO `pet_heart` VALUES (577, 1, 8, '2026-05-02', 1, '牛之心', '2026-05-02 23:19:34', 0);
INSERT INTO `pet_heart` VALUES (578, 1, 9, '2026-05-02', 1, '牛之心', '2026-05-02 23:20:44', 0);
INSERT INTO `pet_heart` VALUES (579, 1, 10, '2026-05-02', 1, '牛之心', '2026-05-02 23:22:54', 0);
INSERT INTO `pet_heart` VALUES (580, 1, 19, '2026-05-02', 1, '牛之心', '2026-05-02 23:33:09', 0);
INSERT INTO `pet_heart` VALUES (581, 1, 21, '2026-05-02', 1, '牛之心', '2026-05-02 23:35:26', 0);
INSERT INTO `pet_heart` VALUES (582, 1, 15, '2026-05-02', 1, '牛之心', '2026-05-02 23:41:05', 0);
INSERT INTO `pet_heart` VALUES (583, 1, 16, '2026-05-02', 1, '牛之心', '2026-05-02 23:42:38', 0);
INSERT INTO `pet_heart` VALUES (584, 1, 1, '2026-05-03', 1, '牛之心', '2026-05-03 11:29:24', 0);
INSERT INTO `pet_heart` VALUES (585, 1, 2, '2026-05-03', 2, '牛之心', '2026-05-03 11:29:29', 0);
INSERT INTO `pet_heart` VALUES (586, 1, 3, '2026-05-03', 2, '牛之心', '2026-05-03 11:29:32', 0);
INSERT INTO `pet_heart` VALUES (587, 1, 6, '2026-05-03', 2, '牛之心', '2026-05-03 11:33:12', 0);
INSERT INTO `pet_heart` VALUES (588, 1, 8, '2026-05-03', 1, '牛之心', '2026-05-03 11:36:03', 0);
INSERT INTO `pet_heart` VALUES (589, 1, 9, '2026-05-03', 1, '牛之心', '2026-05-03 11:37:48', 0);
INSERT INTO `pet_heart` VALUES (590, 1, 20, '2026-05-03', 2, '牛之心', '2026-05-03 11:49:07', 0);
INSERT INTO `pet_heart` VALUES (591, 1, 21, '2026-05-03', 1, '牛之心', '2026-05-03 11:49:11', 0);
INSERT INTO `pet_heart` VALUES (592, 1, 18, '2026-05-03', 2, '牛之心', '2026-05-03 11:51:33', 0);
INSERT INTO `pet_heart` VALUES (593, 1, 17, '2026-05-03', 2, '牛之心', '2026-05-03 11:51:36', 0);
INSERT INTO `pet_heart` VALUES (594, 1, 5, '2026-05-03', 1, '牛之心', '2026-05-03 23:28:44', 0);
INSERT INTO `pet_heart` VALUES (595, 1, 7, '2026-05-03', 1, '牛之心', '2026-05-03 23:30:49', 0);
INSERT INTO `pet_heart` VALUES (596, 1, 12, '2026-05-03', 1, '牛之心', '2026-05-03 23:34:21', 0);
INSERT INTO `pet_heart` VALUES (597, 1, 14, '2026-05-03', 1, '牛之心', '2026-05-03 23:37:22', 0);
INSERT INTO `pet_heart` VALUES (598, 1, 15, '2026-05-03', 1, '牛之心', '2026-05-03 23:45:46', 0);
INSERT INTO `pet_heart` VALUES (599, 1, 16, '2026-05-03', 1, '牛之心', '2026-05-03 23:46:51', 0);
INSERT INTO `pet_heart` VALUES (600, 1, 3, '2026-05-04', 1, '牛之心', '2026-05-04 11:31:48', 0);
INSERT INTO `pet_heart` VALUES (601, 1, 2, '2026-05-04', 1, '牛之心', '2026-05-04 11:33:00', 0);
INSERT INTO `pet_heart` VALUES (602, 1, 5, '2026-05-04', 2, '牛之心', '2026-05-04 11:35:33', 0);
INSERT INTO `pet_heart` VALUES (603, 1, 8, '2026-05-04', 2, '牛之心', '2026-05-04 11:40:06', 0);
INSERT INTO `pet_heart` VALUES (604, 1, 9, '2026-05-04', 1, '牛之心', '2026-05-04 11:41:41', 0);
INSERT INTO `pet_heart` VALUES (605, 1, 12, '2026-05-04', 2, '牛之心', '2026-05-04 11:44:05', 0);
INSERT INTO `pet_heart` VALUES (606, 1, 11, '2026-05-04', 1, '牛之心', '2026-05-04 11:45:11', 0);
INSERT INTO `pet_heart` VALUES (607, 1, 13, '2026-05-04', 1, '牛之心', '2026-05-04 11:53:10', 0);
INSERT INTO `pet_heart` VALUES (608, 1, 19, '2026-05-04', 1, '牛之心', '2026-05-04 11:58:36', 0);
INSERT INTO `pet_heart` VALUES (609, 1, 18, '2026-05-04', 1, '牛之心', '2026-05-04 12:02:47', 0);
INSERT INTO `pet_heart` VALUES (610, 1, 17, '2026-05-04', 1, '牛之心', '2026-05-04 12:06:10', 0);
INSERT INTO `pet_heart` VALUES (611, 1, 22, '2026-05-04', 1, '牛之心', '2026-05-04 12:06:15', 0);
INSERT INTO `pet_heart` VALUES (612, 1, 15, '2026-05-04', 1, '牛之心', '2026-05-04 12:09:53', 0);
INSERT INTO `pet_heart` VALUES (613, 1, 16, '2026-05-04', 1, '牛之心', '2026-05-04 12:09:56', 0);
INSERT INTO `pet_heart` VALUES (614, 1, 4, '2026-05-04', 1, '牛之心', '2026-05-04 23:03:09', 0);
INSERT INTO `pet_heart` VALUES (615, 1, 6, '2026-05-04', 1, '牛之心', '2026-05-04 23:04:47', 0);
INSERT INTO `pet_heart` VALUES (616, 1, 1, '2026-05-05', 2, '牛之心', '2026-05-05 10:56:34', 0);
INSERT INTO `pet_heart` VALUES (617, 1, 3, '2026-05-05', 1, '牛之心', '2026-05-05 10:58:33', 0);
INSERT INTO `pet_heart` VALUES (618, 1, 4, '2026-05-05', 1, '牛之心', '2026-05-05 11:01:15', 0);
INSERT INTO `pet_heart` VALUES (619, 1, 7, '2026-05-05', 2, '牛之心', '2026-05-05 11:04:44', 0);
INSERT INTO `pet_heart` VALUES (620, 1, 8, '2026-05-05', 2, '牛之心', '2026-05-05 11:05:42', 0);
INSERT INTO `pet_heart` VALUES (621, 1, 9, '2026-05-05', 1, '牛之心', '2026-05-05 11:06:42', 0);
INSERT INTO `pet_heart` VALUES (622, 1, 11, '2026-05-05', 1, '牛之心', '2026-05-05 11:09:55', 0);
INSERT INTO `pet_heart` VALUES (623, 1, 14, '2026-05-05', 2, '牛之心', '2026-05-05 11:11:37', 0);
INSERT INTO `pet_heart` VALUES (624, 1, 18, '2026-05-05', 2, '牛之心', '2026-05-05 11:19:15', 0);
INSERT INTO `pet_heart` VALUES (625, 1, 23, '2026-05-05', 2, '牛之心', '2026-05-05 11:23:07', 0);
INSERT INTO `pet_heart` VALUES (626, 1, 15, '2026-05-05', 1, '牛之心', '2026-05-05 11:24:10', 0);
INSERT INTO `pet_heart` VALUES (627, 1, 16, '2026-05-05', 1, '牛之心', '2026-05-05 11:25:22', 0);
INSERT INTO `pet_heart` VALUES (628, 1, 2, '2026-05-05', 1, '牛之心', '2026-05-05 22:54:48', 0);
INSERT INTO `pet_heart` VALUES (629, 1, 6, '2026-05-05', 1, '牛之心', '2026-05-05 22:57:22', 0);
INSERT INTO `pet_heart` VALUES (630, 1, 21, '2026-05-05', 1, '牛之心', '2026-05-05 23:11:59', 0);
INSERT INTO `pet_heart` VALUES (631, 1, 17, '2026-05-05', 1, '牛之心', '2026-05-05 23:14:23', 0);
INSERT INTO `pet_heart` VALUES (632, 1, 22, '2026-05-05', 1, '牛之心', '2026-05-05 23:15:16', 0);
INSERT INTO `pet_heart` VALUES (633, 1, 3, '2026-05-06', 2, '牛之心', '2026-05-06 10:58:30', 0);
INSERT INTO `pet_heart` VALUES (634, 1, 2, '2026-05-06', 2, '牛之心', '2026-05-06 10:59:25', 0);
INSERT INTO `pet_heart` VALUES (635, 1, 4, '2026-05-06', 2, '牛之心', '2026-05-06 11:00:28', 0);
INSERT INTO `pet_heart` VALUES (636, 1, 9, '2026-05-06', 2, '牛之心', '2026-05-06 11:06:17', 0);
INSERT INTO `pet_heart` VALUES (637, 1, 12, '2026-05-06', 2, '牛之心', '2026-05-06 11:08:39', 0);
INSERT INTO `pet_heart` VALUES (638, 1, 11, '2026-05-06', 2, '牛之心', '2026-05-06 11:09:35', 0);
INSERT INTO `pet_heart` VALUES (639, 1, 13, '2026-05-06', 2, '牛之心', '2026-05-06 11:12:36', 0);
INSERT INTO `pet_heart` VALUES (640, 1, 22, '2026-05-06', 2, '牛之心', '2026-05-06 11:19:30', 0);
INSERT INTO `pet_heart` VALUES (641, 1, 23, '2026-05-06', 2, '牛之心', '2026-05-06 11:20:50', 0);
INSERT INTO `pet_heart` VALUES (642, 1, 15, '2026-05-06', 1, '牛之心', '2026-05-06 11:21:56', 0);
INSERT INTO `pet_heart` VALUES (643, 1, 1, '2026-05-06', 1, '牛之心', '2026-05-06 23:01:40', 0);
INSERT INTO `pet_heart` VALUES (644, 1, 5, '2026-05-06', 1, '牛之心', '2026-05-06 23:05:06', 0);
INSERT INTO `pet_heart` VALUES (645, 1, 7, '2026-05-06', 1, '牛之心', '2026-05-06 23:07:11', 0);
INSERT INTO `pet_heart` VALUES (646, 1, 8, '2026-05-06', 1, '牛之心', '2026-05-06 23:08:19', 0);
INSERT INTO `pet_heart` VALUES (647, 1, 10, '2026-05-06', 1, '牛之心', '2026-05-06 23:11:00', 0);
INSERT INTO `pet_heart` VALUES (648, 1, 14, '2026-05-06', 1, '牛之心', '2026-05-06 23:14:41', 0);
INSERT INTO `pet_heart` VALUES (649, 1, 19, '2026-05-06', 1, '牛之心', '2026-05-06 23:16:35', 0);
INSERT INTO `pet_heart` VALUES (650, 1, 20, '2026-05-06', 1, '牛之心', '2026-05-06 23:17:27', 0);
INSERT INTO `pet_heart` VALUES (651, 1, 18, '2026-05-06', 1, '牛之心', '2026-05-06 23:19:32', 0);
INSERT INTO `pet_heart` VALUES (652, 1, 24, '2026-05-06', 1, '水豚之心', '2026-05-06 23:24:06', 0);
INSERT INTO `pet_heart` VALUES (653, 1, 6, '2026-05-07', 1, '牛之心', '2026-05-07 11:09:14', 0);
INSERT INTO `pet_heart` VALUES (654, 1, 5, '2026-05-07', 2, '牛之心', '2026-05-07 11:10:26', 0);
INSERT INTO `pet_heart` VALUES (655, 1, 8, '2026-05-07', 1, '牛之心', '2026-05-07 11:13:40', 0);
INSERT INTO `pet_heart` VALUES (656, 1, 12, '2026-05-07', 1, '牛之心', '2026-05-07 11:18:02', 0);
INSERT INTO `pet_heart` VALUES (657, 1, 19, '2026-05-07', 2, '牛之心', '2026-05-07 11:28:45', 0);
INSERT INTO `pet_heart` VALUES (658, 1, 4, '2026-05-07', 1, '牛之心', '2026-05-07 22:55:56', 0);
INSERT INTO `pet_heart` VALUES (659, 1, 7, '2026-05-07', 1, '牛之心', '2026-05-07 22:58:57', 0);
INSERT INTO `pet_heart` VALUES (660, 1, 10, '2026-05-07', 1, '牛之心', '2026-05-07 23:02:16', 0);
INSERT INTO `pet_heart` VALUES (661, 1, 11, '2026-05-07', 1, '牛之心', '2026-05-07 23:04:13', 0);
INSERT INTO `pet_heart` VALUES (662, 1, 14, '2026-05-07', 1, '牛之心', '2026-05-07 23:05:18', 0);
INSERT INTO `pet_heart` VALUES (663, 1, 13, '2026-05-07', 1, '牛之心', '2026-05-07 23:06:49', 0);
INSERT INTO `pet_heart` VALUES (664, 1, 20, '2026-05-07', 1, '牛之心', '2026-05-07 23:08:43', 0);
INSERT INTO `pet_heart` VALUES (665, 1, 21, '2026-05-07', 1, '牛之心', '2026-05-07 23:09:54', 0);
INSERT INTO `pet_heart` VALUES (666, 1, 17, '2026-05-07', 1, '牛之心', '2026-05-07 23:11:55', 0);
INSERT INTO `pet_heart` VALUES (667, 1, 3, '2026-05-08', 2, '牛之心', '2026-05-08 11:25:52', 0);
INSERT INTO `pet_heart` VALUES (668, 1, 6, '2026-05-08', 1, '牛之心', '2026-05-08 11:29:24', 0);
INSERT INTO `pet_heart` VALUES (669, 1, 8, '2026-05-08', 1, '牛之心', '2026-05-08 11:32:42', 0);
INSERT INTO `pet_heart` VALUES (670, 1, 10, '2026-05-08', 1, '牛之心', '2026-05-08 11:35:08', 0);
INSERT INTO `pet_heart` VALUES (671, 1, 12, '2026-05-08', 1, '牛之心', '2026-05-08 11:36:15', 0);
INSERT INTO `pet_heart` VALUES (672, 1, 14, '2026-05-08', 1, '牛之心', '2026-05-08 11:38:43', 0);
INSERT INTO `pet_heart` VALUES (673, 1, 18, '2026-05-08', 2, '牛之心', '2026-05-08 11:46:19', 0);
INSERT INTO `pet_heart` VALUES (674, 1, 22, '2026-05-08', 1, '牛之心', '2026-05-08 11:48:41', 0);
INSERT INTO `pet_heart` VALUES (675, 1, 23, '2026-05-08', 2, '牛之心', '2026-05-08 11:50:23', 0);
INSERT INTO `pet_heart` VALUES (676, 1, 9, '2026-05-08', 1, '牛之心', '2026-05-08 23:00:00', 0);
INSERT INTO `pet_heart` VALUES (677, 1, 13, '2026-05-08', 1, '牛之心', '2026-05-08 23:04:50', 0);
INSERT INTO `pet_heart` VALUES (678, 1, 21, '2026-05-08', 1, '牛之心', '2026-05-08 23:08:04', 0);
INSERT INTO `pet_heart` VALUES (679, 1, 15, '2026-05-08', 1, '牛之心', '2026-05-08 23:13:17', 0);
INSERT INTO `pet_heart` VALUES (680, 1, 3, '2026-05-09', 2, '牛之心', '2026-05-09 11:01:07', 0);
INSERT INTO `pet_heart` VALUES (681, 1, 6, '2026-05-09', 1, '牛之心', '2026-05-09 11:02:25', 0);
INSERT INTO `pet_heart` VALUES (682, 1, 7, '2026-05-09', 1, '牛之心', '2026-05-09 11:04:54', 0);
INSERT INTO `pet_heart` VALUES (683, 1, 8, '2026-05-09', 1, '牛之心', '2026-05-09 11:05:50', 0);
INSERT INTO `pet_heart` VALUES (684, 1, 9, '2026-05-09', 1, '牛之心', '2026-05-09 11:06:50', 0);
INSERT INTO `pet_heart` VALUES (685, 1, 12, '2026-05-09', 2, '牛之心', '2026-05-09 11:09:00', 0);
INSERT INTO `pet_heart` VALUES (686, 1, 17, '2026-05-09', 1, '牛之心', '2026-05-09 11:20:00', 0);
INSERT INTO `pet_heart` VALUES (687, 1, 22, '2026-05-09', 2, '牛之心', '2026-05-09 11:21:09', 0);
INSERT INTO `pet_heart` VALUES (688, 1, 16, '2026-05-09', 1, '牛之心', '2026-05-09 11:25:20', 0);
INSERT INTO `pet_heart` VALUES (689, 1, 4, '2026-05-09', 1, '牛之心', '2026-05-09 22:56:24', 0);
INSERT INTO `pet_heart` VALUES (690, 1, 10, '2026-05-09', 1, '牛之心', '2026-05-09 23:01:55', 0);
INSERT INTO `pet_heart` VALUES (691, 1, 13, '2026-05-09', 1, '牛之心', '2026-05-09 23:06:28', 0);
INSERT INTO `pet_heart` VALUES (692, 1, 21, '2026-05-09', 1, '牛之心', '2026-05-09 23:09:27', 0);
INSERT INTO `pet_heart` VALUES (693, 1, 5, '2026-05-10', 1, '牛之心', '2026-05-10 11:37:08', 0);
INSERT INTO `pet_heart` VALUES (694, 1, 8, '2026-05-10', 2, '牛之心', '2026-05-10 11:40:30', 0);
INSERT INTO `pet_heart` VALUES (695, 1, 11, '2026-05-10', 1, '牛之心', '2026-05-10 11:45:12', 0);
INSERT INTO `pet_heart` VALUES (696, 1, 14, '2026-05-10', 2, '牛之心', '2026-05-10 11:46:08', 0);
INSERT INTO `pet_heart` VALUES (697, 1, 13, '2026-05-10', 1, '牛之心', '2026-05-10 11:47:21', 0);
INSERT INTO `pet_heart` VALUES (698, 1, 19, '2026-05-10', 2, '牛之心', '2026-05-10 11:48:34', 0);
INSERT INTO `pet_heart` VALUES (699, 1, 20, '2026-05-10', 2, '牛之心', '2026-05-10 11:49:29', 0);
INSERT INTO `pet_heart` VALUES (700, 1, 18, '2026-05-10', 2, '牛之心', '2026-05-10 11:59:19', 0);
INSERT INTO `pet_heart` VALUES (701, 1, 17, '2026-05-10', 2, '牛之心', '2026-05-10 12:00:37', 0);
INSERT INTO `pet_heart` VALUES (702, 1, 23, '2026-05-10', 2, '牛之心', '2026-05-10 12:03:46', 0);
INSERT INTO `pet_heart` VALUES (703, 1, 1, '2026-05-10', 1, '牛之心', '2026-05-10 22:45:04', 0);
INSERT INTO `pet_heart` VALUES (704, 1, 3, '2026-05-10', 1, '牛之心', '2026-05-10 22:45:49', 0);
INSERT INTO `pet_heart` VALUES (705, 1, 9, '2026-05-10', 1, '牛之心', '2026-05-10 22:51:46', 0);
INSERT INTO `pet_heart` VALUES (706, 1, 12, '2026-05-10', 1, '牛之心', '2026-05-10 22:53:23', 0);
INSERT INTO `pet_heart` VALUES (707, 1, 21, '2026-05-10', 1, '牛之心', '2026-05-10 22:58:32', 0);
INSERT INTO `pet_heart` VALUES (708, 1, 16, '2026-05-10', 1, '牛之心', '2026-05-10 23:04:18', 0);
INSERT INTO `pet_heart` VALUES (709, 1, 24, '2026-05-10', 1, '水豚之心', '2026-05-10 23:04:26', 0);
INSERT INTO `pet_heart` VALUES (710, 1, 1, '2026-05-11', 2, '牛之心', '2026-05-11 10:48:32', 0);
INSERT INTO `pet_heart` VALUES (711, 1, 3, '2026-05-11', 2, '牛之心', '2026-05-11 10:49:42', 0);
INSERT INTO `pet_heart` VALUES (712, 1, 2, '2026-05-11', 2, '牛之心', '2026-05-11 10:50:56', 0);
INSERT INTO `pet_heart` VALUES (713, 1, 5, '2026-05-11', 1, '牛之心', '2026-05-11 10:54:23', 0);
INSERT INTO `pet_heart` VALUES (714, 1, 7, '2026-05-11', 2, '牛之心', '2026-05-11 10:55:31', 0);
INSERT INTO `pet_heart` VALUES (715, 1, 9, '2026-05-11', 2, '牛之心', '2026-05-11 10:57:22', 0);
INSERT INTO `pet_heart` VALUES (716, 1, 10, '2026-05-11', 1, '牛之心', '2026-05-11 10:59:18', 0);
INSERT INTO `pet_heart` VALUES (717, 1, 12, '2026-05-11', 2, '牛之心', '2026-05-11 11:00:23', 0);
INSERT INTO `pet_heart` VALUES (718, 1, 11, '2026-05-11', 2, '牛之心', '2026-05-11 11:01:20', 0);
INSERT INTO `pet_heart` VALUES (719, 1, 14, '2026-05-11', 2, '牛之心', '2026-05-11 11:02:50', 0);
INSERT INTO `pet_heart` VALUES (720, 1, 20, '2026-05-11', 2, '牛之心', '2026-05-11 11:07:12', 0);
INSERT INTO `pet_heart` VALUES (721, 1, 21, '2026-05-11', 2, '牛之心', '2026-05-11 11:07:15', 0);
INSERT INTO `pet_heart` VALUES (722, 1, 18, '2026-05-11', 2, '牛之心', '2026-05-11 11:08:52', 0);
INSERT INTO `pet_heart` VALUES (723, 1, 17, '2026-05-11', 2, '牛之心', '2026-05-11 11:09:58', 0);
INSERT INTO `pet_heart` VALUES (724, 1, 23, '2026-05-11', 1, '牛之心', '2026-05-11 11:12:24', 0);
INSERT INTO `pet_heart` VALUES (725, 1, 15, '2026-05-11', 2, '牛之心', '2026-05-11 11:13:30', 0);
INSERT INTO `pet_heart` VALUES (726, 1, 6, '2026-05-11', 1, '牛之心', '2026-05-11 23:14:13', 0);
INSERT INTO `pet_heart` VALUES (727, 1, 3, '2026-05-12', 1, '牛之心', '2026-05-12 11:12:32', 0);
INSERT INTO `pet_heart` VALUES (728, 1, 2, '2026-05-12', 1, '牛之心', '2026-05-12 11:13:33', 0);
INSERT INTO `pet_heart` VALUES (729, 1, 4, '2026-05-12', 1, '牛之心', '2026-05-12 11:14:54', 0);
INSERT INTO `pet_heart` VALUES (730, 1, 8, '2026-05-12', 1, '牛之心', '2026-05-12 11:19:35', 0);
INSERT INTO `pet_heart` VALUES (731, 1, 19, '2026-05-12', 1, '牛之心', '2026-05-12 11:33:40', 0);
INSERT INTO `pet_heart` VALUES (732, 1, 20, '2026-05-12', 1, '牛之心', '2026-05-12 11:35:13', 0);
INSERT INTO `pet_heart` VALUES (733, 1, 21, '2026-05-12', 1, '牛之心', '2026-05-12 11:36:58', 0);
INSERT INTO `pet_heart` VALUES (734, 1, 22, '2026-05-12', 1, '牛之心', '2026-05-12 11:41:59', 0);
INSERT INTO `pet_heart` VALUES (735, 1, 15, '2026-05-12', 1, '牛之心', '2026-05-12 11:46:15', 0);

-- ----------------------------
-- Table structure for user_info
-- ----------------------------
DROP TABLE IF EXISTS `user_info`;
CREATE TABLE `user_info`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `username` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '用户名',
  `password` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '密码',
  `total_balance` bigint NOT NULL DEFAULT 0 COMMENT '当前总金币',
  `max_health_points` int NOT NULL DEFAULT 100 COMMENT '最大生命值',
  `max_defense_value` int NOT NULL DEFAULT 10 COMMENT '最大防御值',
  `created_at` datetime NOT NULL COMMENT '创建时间',
  `updated_at` datetime NOT NULL COMMENT '更新时间',
  `deleted` int NOT NULL DEFAULT 0 COMMENT '逻辑删除标志',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `username`(`username` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 3 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '用户信息表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of user_info
-- ----------------------------
INSERT INTO `user_info` VALUES (1, '沉眠之海', 'tthszyyzqs', 11219, 1740, 178, '2026-03-30 11:12:50', '2026-03-30 11:12:50', 0);
INSERT INTO `user_info` VALUES (2, '枫gg', '123456', 100, 100, 10, '2026-03-31 11:03:26', '2026-03-31 11:03:26', 0);

SET FOREIGN_KEY_CHECKS = 1;
