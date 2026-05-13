package com.createmagic.cointracker.entity;

import com.baomidou.mybatisplus.annotation.*;
import lombok.Data;
import java.time.LocalDate;
import java.time.LocalDateTime;

@Data
@TableName("coin_record")
public class CoinRecord {
    @TableId(type = IdType.AUTO)
    private Long id;

    @TableField("user_id")
    private Long userId;

    @TableField("date")
    private LocalDate date;

    @TableField("balance_change")
    private Long balanceChange;

    @TableField("today_balance")
    private Long todayBalance;

    @TableField(value = "created_at", fill = FieldFill.INSERT)
    private LocalDateTime createdAt;

    @TableField(value = "deleted")
    private Integer deleted;
}
