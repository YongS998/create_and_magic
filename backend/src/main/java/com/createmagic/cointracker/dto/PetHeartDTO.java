package com.createmagic.cointracker.dto;

import lombok.Data;

@Data
public class PetHeartDTO {
    private Long id;
    private String date;
    private Long characterId;
    private String characterName;
    private Integer count;
    private String accountRemark;
    private String createdAt;
}
