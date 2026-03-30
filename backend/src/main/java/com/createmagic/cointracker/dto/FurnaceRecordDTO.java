package com.createmagic.cointracker.dto;

import lombok.Data;

@Data
public class FurnaceRecordDTO {
    private Long id;
    private Long categoryId;
    private String categoryName;
    private String smeltMaterial;
    private String fuelName;
    private Integer fuelCount;
    private String remark;
    private String createdAt;
}
