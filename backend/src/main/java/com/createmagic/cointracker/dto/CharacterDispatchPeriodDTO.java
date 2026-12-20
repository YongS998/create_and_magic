package com.createmagic.cointracker.dto;

import lombok.Data;

import java.util.List;

@Data
public class CharacterDispatchPeriodDTO {
    private Long id;
    private Long characterId;
    private String characterName;
    private String startDate;
    private String endDate;

    /** 批量设置派遣期时使用 */
    private List<Long> characterIds;
}
