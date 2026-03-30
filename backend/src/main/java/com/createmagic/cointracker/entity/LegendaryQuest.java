package com.createmagic.cointracker.entity;

import com.baomidou.mybatisplus.annotation.*;
import lombok.Data;
import java.time.LocalDate;
import java.time.LocalDateTime;

@Data
@TableName("legendary_quest")
public class LegendaryQuest {
    @TableId(type = IdType.AUTO)
    private Long id;

    @TableField("user_id")
    private Long userId;

    @TableField("date")
    private LocalDate date;

    @TableField("quest_name")
    private String questName;

    @TableField("character_name")
    private String characterName;

    @TableField("account_remark")
    private String accountRemark;

    @TableField(value = "created_at", fill = FieldFill.INSERT)
    private LocalDateTime createdAt;

    @TableField(value = "deleted")
    private Integer deleted;
}
