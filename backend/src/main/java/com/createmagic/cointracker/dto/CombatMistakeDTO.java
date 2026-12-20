package com.createmagic.cointracker.dto;

import lombok.Data;

@Data
public class CombatMistakeDTO {
    private Long id;
    private Long categoryId;
    private String categoryName;
    private String categoryColor;
    private String battleDate;
    private String opponent;
    private Integer outcome;
    private String mistakeDescription;
    private String rootCause;
    private String improvementPlan;
    private Integer status;
    private String lessonLearned;
    private String createdAt;
    private String updatedAt;
}
