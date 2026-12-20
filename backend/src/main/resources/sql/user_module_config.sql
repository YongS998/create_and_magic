-- User Module Config Table
CREATE TABLE IF NOT EXISTS `user_module_config` (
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
