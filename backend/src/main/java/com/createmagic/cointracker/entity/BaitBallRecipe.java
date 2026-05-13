package com.createmagic.cointracker.entity;

import com.baomidou.mybatisplus.annotation.*;
import lombok.Data;
import java.time.LocalDateTime;

@Data
@TableName("bait_ball_recipe")
public class BaitBallRecipe {
    @TableId(type = IdType.AUTO)
    private Long id;

    @TableField("name")
    private String name;

    @TableField("rune_crystal_cost")
    private Integer runeCrystalCost;

    @TableField("broken_pearl_cost")
    private Integer brokenPearlCost;

    @TableField("crustacean_cost")
    private Integer crustaceanCost;

    @TableField("crustacean_type")
    private String crustaceanType;

    @TableField("duration_hours")
    private Integer durationHours;

    @TableField("sort_order")
    private Integer sortOrder;

    @TableField(value = "created_at", fill = FieldFill.INSERT)
    private LocalDateTime createdAt;

    @TableField(value = "updated_at", fill = FieldFill.INSERT_UPDATE)
    private LocalDateTime updatedAt;

    @TableField("deleted")
    private Integer deleted;
}
