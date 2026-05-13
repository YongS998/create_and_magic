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

    @TableField("character_id")
    private Long characterId;

    @TableField("date")
    private LocalDate date;

    @TableField("quest_name")
    private String questName;

    @TableField("account_remark")
    private String accountRemark;

    @TableField("dispatched")
    private Integer dispatched;

    @TableField("next_character_id")
    private Long nextCharacterId;

    @TableField(value = "created_at", fill = FieldFill.INSERT)
    private LocalDateTime createdAt;

    @TableField(value = "deleted")
    private Integer deleted;
}
