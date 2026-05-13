package com.createmagic.cointracker.dto;

import lombok.Data;

@Data
public class LegendaryQuestDTO {
    private Long id;
    private String date;
    private String questName;
    private Long characterId;
    private String characterName;
    private String accountRemark;
    private Integer dispatched;
    private Long nextCharacterId;
    private String nextCharacterName;
    private String createdAt;
}
