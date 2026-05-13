package com.createmagic.cointracker.dto;

import lombok.Data;

@Data
public class FishingRobotRecordDTO {
    private Long id;
    private Long userId;
    private Long characterId;
    private String characterName;
    private Long positionId;
    private String positionName;
    private Long recipeId;
    private String recipeName;
    private Integer baitBallCount;
    private String startTime;
    private String estimatedFinishTime;
    private String createdAt;
}
