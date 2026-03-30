package com.createmagic.cointracker.entity;

import com.baomidou.mybatisplus.annotation.*;
import lombok.Data;
import java.time.LocalDateTime;

@Data
@TableName("game_goal")
public class GameGoal {
    @TableId(type = IdType.AUTO)
    private Long id;

    @TableField("user_id")
    private Long userId;

    @TableField("goal_type")
    private Integer goalType;

    @TableField("goal_name")
    private String goalName;

    @TableField("target_item")
    private String targetItem;

    @TableField("opened_count")
    private Integer openedCount;

    @TableField("pity_count")
    private Integer pityCount;

    @TableField("cost_per_box")
    private Integer costPerBox;

    @TableField("total_pity_coins")
    private Integer totalPityCoins;

    @TableField("current_coins")
    private Integer currentCoins;

    @TableField("is_lucky")
    private Integer isLucky;

    @TableField("target_amount")
    private Integer targetAmount;

    @TableField("current_amount")
    private Integer currentAmount;

    @TableField("unit_price")
    private Integer unitPrice;

    @TableField("is_pinned")
    private Integer isPinned;

    @TableField("status")
    private Integer status;

    @TableField(value = "created_at", fill = FieldFill.INSERT)
    private LocalDateTime createdAt;

    @TableField(value = "updated_at", fill = FieldFill.INSERT_UPDATE)
    private LocalDateTime updatedAt;

    @TableField(value = "deleted")
    private Integer deleted;
}
