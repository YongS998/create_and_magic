package com.createmagic.cointracker.entity;

import com.baomidou.mybatisplus.annotation.*;
import lombok.Data;
import java.time.LocalDateTime;

@Data
@TableName("fishing_robot_record")
public class FishingRobotRecord {
    @TableId(type = IdType.AUTO)
    private Long id;

    @TableField("user_id")
    private Long userId;

    @TableField("character_id")
    private Long characterId;

    @TableField("position_id")
    private Long positionId;

    @TableField("recipe_id")
    private Long recipeId;

    @TableField("bait_ball_count")
    private Integer baitBallCount;

    @TableField("start_time")
    private LocalDateTime startTime;

    @TableField(value = "created_at", fill = FieldFill.INSERT)
    private LocalDateTime createdAt;

    @TableField("deleted")
    private Integer deleted;
}
