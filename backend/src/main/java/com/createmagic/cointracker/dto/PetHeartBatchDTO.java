package com.createmagic.cointracker.dto;

import lombok.Data;
import java.util.List;

@Data
public class PetHeartBatchDTO {
    private String date;
    private List<CharacterHeartEntry> records;

    @Data
    public static class CharacterHeartEntry {
        private Long characterId;
        private Integer count;
        private String accountRemark;
    }
}
