CREATE DATABASE IF NOT EXISTS create_and_magic CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

USE create_and_magic;

CREATE TABLE IF NOT EXISTS user_info (
    id BIGINT AUTO_INCREMENT PRIMARY KEY COMMENT '主键ID',
    username VARCHAR(50) NOT NULL UNIQUE COMMENT '用户名',
    password VARCHAR(100) NOT NULL COMMENT '密码',
    total_balance BIGINT NOT NULL DEFAULT 0 COMMENT '当前总金币',
    max_health_points INT NOT NULL DEFAULT 100 COMMENT '最大生命值',
    max_defense_value INT NOT NULL DEFAULT 10 COMMENT '最大防御值',
    created_at DATETIME NOT NULL COMMENT '创建时间',
    updated_at DATETIME NOT NULL COMMENT '更新时间',
    deleted INT NOT NULL DEFAULT 0 COMMENT '逻辑删除标志'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='用户信息表';

CREATE TABLE IF NOT EXISTS coin_record (
    id BIGINT AUTO_INCREMENT PRIMARY KEY COMMENT '主键ID',
    user_id BIGINT NOT NULL COMMENT '用户ID',
    date DATE NOT NULL COMMENT '日期',
    balance_change BIGINT NOT NULL COMMENT '金币变化值（正数收入，负数支出）',
    created_at DATETIME NOT NULL COMMENT '创建时间',
    deleted INT NOT NULL DEFAULT 0 COMMENT '逻辑删除标志',
    INDEX idx_user_id (user_id),
    INDEX idx_date (date)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='金币记录表';

CREATE TABLE IF NOT EXISTS game_goal (
    id BIGINT AUTO_INCREMENT PRIMARY KEY COMMENT '主键ID',
    user_id BIGINT NOT NULL COMMENT '用户ID',
    goal_type TINYINT NOT NULL COMMENT '目标类型：1=开礼盒，2=攒物资',
    goal_name VARCHAR(100) NOT NULL COMMENT '目标名称',
    target_item VARCHAR(100) NOT NULL COMMENT '目标物品',
    opened_count INT NOT NULL DEFAULT 0 COMMENT '已开礼盒数（开礼盒类型）',
    pity_count INT NOT NULL DEFAULT 0 COMMENT '保底礼盒数（开礼盒类型）',
    cost_per_box INT NOT NULL DEFAULT 0 COMMENT '每个礼盒所需金币（开礼盒类型）',
    total_pity_coins INT NOT NULL DEFAULT 0 COMMENT '保底总金币数（开礼盒类型）',
    current_coins INT NOT NULL DEFAULT 0 COMMENT '当前已有金币（开礼盒类型）',
    is_lucky TINYINT NOT NULL DEFAULT 0 COMMENT '是否欧皇：0=否，1=是（开礼盒类型）',
    target_amount INT NOT NULL DEFAULT 0 COMMENT '目标数量（攒物资类型）',
    current_amount INT NOT NULL DEFAULT 0 COMMENT '当前已有数量（攒物资类型）',
    unit_price INT NOT NULL DEFAULT 0 COMMENT '物资单价金币（攒物资类型）',
    is_pinned TINYINT NOT NULL DEFAULT 0 COMMENT '是否置顶：0=否，1=是',
    status TINYINT NOT NULL DEFAULT 0 COMMENT '状态：0=进行中，1=已完成，2=已放弃',
    created_at DATETIME NOT NULL COMMENT '创建时间',
    updated_at DATETIME NOT NULL COMMENT '更新时间',
    deleted INT NOT NULL DEFAULT 0 COMMENT '逻辑删除标志',
    INDEX idx_user_id (user_id),
    INDEX idx_is_pinned (user_id, is_pinned)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='游戏目标表';

CREATE TABLE IF NOT EXISTS legendary_quest (
    id BIGINT AUTO_INCREMENT PRIMARY KEY COMMENT '主键ID',
    user_id BIGINT NOT NULL COMMENT '用户ID',
    date DATE NOT NULL COMMENT '日期',
    quest_name VARCHAR(100) NOT NULL COMMENT '任务名称',
    character_name VARCHAR(100) NOT NULL COMMENT '传说角色名',
    account_remark VARCHAR(50) DEFAULT NULL COMMENT '账号备注',
    created_at DATETIME NOT NULL COMMENT '创建时间',
    deleted INT NOT NULL DEFAULT 0 COMMENT '逻辑删除标志',
    INDEX idx_user_id (user_id),
    INDEX idx_date (date)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='传说任务表';

CREATE TABLE IF NOT EXISTS pet_heart (
    id BIGINT AUTO_INCREMENT PRIMARY KEY COMMENT '主键ID',
    user_id BIGINT NOT NULL COMMENT '用户ID',
    date DATE NOT NULL COMMENT '日期',
    character_name VARCHAR(100) NOT NULL COMMENT '角色名',
    count INT NOT NULL DEFAULT 1 COMMENT '获得宠物之心次数',
    account_remark VARCHAR(50) DEFAULT NULL COMMENT '账号备注',
    created_at DATETIME NOT NULL COMMENT '创建时间',
    deleted INT NOT NULL DEFAULT 0 COMMENT '逻辑删除标志',
    INDEX idx_user_id (user_id),
    INDEX idx_date (date),
    UNIQUE INDEX uk_user_char_date (user_id, character_name, date)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='宠物之心记录表';

CREATE TABLE IF NOT EXISTS furnace_category (
    id BIGINT AUTO_INCREMENT PRIMARY KEY COMMENT '主键ID',
    name VARCHAR(100) NOT NULL COMMENT '分类名称',
    sort_order INT NOT NULL DEFAULT 0 COMMENT '排序权重',
    created_at DATETIME NOT NULL COMMENT '创建时间',
    updated_at DATETIME NOT NULL COMMENT '更新时间',
    deleted INT NOT NULL DEFAULT 0 COMMENT '逻辑删除标志'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='熔炉分类表';

CREATE TABLE IF NOT EXISTS furnace_record (
    id BIGINT AUTO_INCREMENT PRIMARY KEY COMMENT '主键ID',
    category_id BIGINT NOT NULL COMMENT '关联熔炉分类ID',
    smelt_material VARCHAR(100) NOT NULL COMMENT '熔炼材料名称',
    fuel_name VARCHAR(100) NOT NULL COMMENT '燃料名称',
    fuel_count INT NOT NULL DEFAULT 0 COMMENT '熔炼一组所需燃料数量',
    remark VARCHAR(200) DEFAULT NULL COMMENT '备注',
    created_at DATETIME NOT NULL COMMENT '创建时间',
    updated_at DATETIME NOT NULL COMMENT '更新时间',
    deleted INT NOT NULL DEFAULT 0 COMMENT '逻辑删除标志',
    INDEX idx_category_id (category_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='熔炉时间管理表';
