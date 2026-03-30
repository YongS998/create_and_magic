package com.createmagic.cointracker.dto;

import com.fasterxml.jackson.annotation.JsonFormat;
import lombok.Data;

@Data
public class CoinRecordDTO {
  private Long id;
  private Long userId;
  private String date;
  private Long balanceChange;
  private String createdAt;
}
