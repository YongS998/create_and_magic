package com.createmagic.cointracker.dto;

import lombok.Data;

@Data
public class FurnaceCategoryDTO {
    private Long id;
    private String name;
    private Integer sortOrder;
    private String createdAt;
}
