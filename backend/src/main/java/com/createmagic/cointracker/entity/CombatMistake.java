package com.createmagic.cointracker.entity;

import com.baomidou.mybatisplus.annotation.*;
import lombok.Data;
import java.time.LocalDate;
import java.time.LocalDateTime;

@Data
@TableName("combat_mistake")
public class CombatMistake {
    @TableId(type = IdType.AUTO)
    private Long id;

    @TableField("user_id")
    private Long userId;

    @TableField("category_id")
    private Long categoryId;

    @TableField("battle_date")
    private LocalDate battleDate;

    @TableField("opponent")
    private String opponent;

    @TableField("outcome")
    private Integer outcome;

    @TableField("mistake_description")
    private String mistakeDescription;

    @TableField("root_cause")
    private String rootCause;

    @TableField("improvement_plan")
    private String improvementPlan;

    @TableField("status")
    private Integer status;

    @TableField("lesson_learned")
    private String lessonLearned;

    @TableField(value = "created_at", fill = FieldFill.INSERT)
    private LocalDateTime createdAt;

    @TableField(value = "updated_at", fill = FieldFill.INSERT_UPDATE)
    private LocalDateTime updatedAt;

    @TableField("deleted")
    private Integer deleted;
}
