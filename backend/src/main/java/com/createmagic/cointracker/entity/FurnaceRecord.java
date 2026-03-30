package com.createmagic.cointracker.entity;

import com.baomidou.mybatisplus.annotation.*;
import lombok.Data;
import java.time.LocalDateTime;

@Data
@TableName("furnace_record")
public class FurnaceRecord {
    @TableId(type = IdType.AUTO)
    private Long id;

    @TableField("category_id")
    private Long categoryId;

    @TableField("smelt_material")
    private String smeltMaterial;

    @TableField("fuel_name")
    private String fuelName;

    @TableField("fuel_count")
    private Integer fuelCount;

    @TableField("remark")
    private String remark;

    @TableField(value = "created_at", fill = FieldFill.INSERT)
    private LocalDateTime createdAt;

    @TableField(value = "updated_at", fill = FieldFill.INSERT)
    private LocalDateTime updatedAt;

    @TableField("deleted")
    private Integer deleted;
}
