package com.createmagic.cointracker.dto;

import lombok.Data;

@Data
public class UserInfoDTO {
    private Long id;
    private String username;
    private Long totalBalance;
    private Integer maxHealthPoints;
    private Integer maxDefenseValue;
    private String createdAt;
    private String updatedAt;
}
