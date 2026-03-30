package com.createmagic.cointracker.dto;

import lombok.Data;

@Data
public class GameGoalDTO {
    private Long id;
    private Integer goalType;
    private String goalName;
    private String targetItem;
    private Integer openedCount;
    private Integer pityCount;
    private Integer costPerBox;
    private Integer totalPityCoins;
    private Integer currentCoins;
    private Integer isLucky;
    private Integer targetAmount;
    private Integer currentAmount;
    private Integer unitPrice;
    private Integer isPinned;
    private Integer status;
    private String createdAt;
    private String updatedAt;

    private Double progress;
    private Integer convertibleCount;
    private Integer totalNeededCoins;
    private Long userTotalCoins;
}
