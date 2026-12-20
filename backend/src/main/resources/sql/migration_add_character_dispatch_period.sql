-- 角色派遣期表：记录每个角色"哪段时间在派遣"
-- 一个角色可以有多段派遣期（停用后重新启用 = 新增一段，而不是修改旧段）
-- 传说任务的"月度传说率"分母 = 派遣中的角色数 × 天数，数据来自本表

CREATE TABLE IF NOT EXISTS `character_dispatch_period` (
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
