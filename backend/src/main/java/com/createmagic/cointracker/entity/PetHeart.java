package com.createmagic.cointracker.entity;

import com.baomidou.mybatisplus.annotation.*;
import lombok.Data;
import java.time.LocalDate;
import java.time.LocalDateTime;

@Data
@TableName("pet_heart")
public class PetHeart {
    @TableId(type = IdType.AUTO)
    private Long id;

    @TableField("user_id")
    private Long userId;

    @TableField("date")
    private LocalDate date;

    @TableField("character_name")
    private String characterName;

    @TableField("count")
    private Integer count;

    @TableField("account_remark")
    private String accountRemark;

    @TableField(value = "created_at", fill = FieldFill.INSERT)
    private LocalDateTime createdAt;

    @TableField(value = "deleted")
    private Integer deleted;
}
