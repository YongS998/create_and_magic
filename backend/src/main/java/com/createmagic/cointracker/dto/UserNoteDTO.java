package com.createmagic.cointracker.dto;

import lombok.Data;

@Data
public class UserNoteDTO {
    private Long id;
    private String content;
    private String createdAt;
}
