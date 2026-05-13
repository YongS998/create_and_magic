package com.createmagic.cointracker.dto;

import lombok.Data;

@Data
public class BaitBallRecipeDTO {
    private Long id;
    private String name;
    private Integer runeCrystalCost;
    private Integer brokenPearlCost;
    private Integer crustaceanCost;
    private String crustaceanType;
    private Integer durationHours;
    private Integer sortOrder;
    private String createdAt;
}
