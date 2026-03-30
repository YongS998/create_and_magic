package com.createmagic.cointracker.entity;

import com.baomidou.mybatisplus.annotation.*;
import lombok.Data;
import java.time.LocalDateTime;

@Data
@TableName("user_info")
public class UserInfo {
  @TableId(type = IdType.AUTO)
  private Long id;

  @TableField("username")
  private String username;

  @TableField("password")
  private String password;

  @TableField("total_balance")
  private Long totalBalance;

  @TableField("max_health_points")
  private Integer maxHealthPoints;

  @TableField("max_defense_value")
  private Integer maxDefenseValue;

  @TableField(value = "created_at", fill = FieldFill.INSERT)
  private LocalDateTime createdAt;

  @TableField(value = "updated_at", fill = FieldFill.INSERT_UPDATE)
  private LocalDateTime updatedAt;

  @TableField(value = "deleted")
  private Integer deleted;
}
