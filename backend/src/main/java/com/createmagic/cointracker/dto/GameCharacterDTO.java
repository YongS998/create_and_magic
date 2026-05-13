package com.createmagic.cointracker.dto;

import lombok.Data;

@Data
public class GameCharacterDTO {
    private Long id;
    private Long userId;
    private String name;
    private String createdAt;
    private String updatedAt;
}
