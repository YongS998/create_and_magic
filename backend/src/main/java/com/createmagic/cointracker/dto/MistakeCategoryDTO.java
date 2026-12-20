package com.createmagic.cointracker.dto;

import lombok.Data;

@Data
public class MistakeCategoryDTO {
    private Long id;
    private String name;
    private String color;
    private Integer sortOrder;
    private String createdAt;
}
