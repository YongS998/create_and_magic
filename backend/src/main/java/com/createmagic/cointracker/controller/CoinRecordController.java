package com.createmagic.cointracker.controller;

import com.createmagic.cointracker.dto.CoinRecordDTO;
import com.createmagic.cointracker.service.CoinRecordService;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/record")
@RequiredArgsConstructor
public class CoinRecordController {
    private final CoinRecordService coinRecordService;

    @GetMapping("/list")
    public ResponseEntity<List<CoinRecordDTO>> getAllRecords() {
        List<CoinRecordDTO> records = coinRecordService.getAllRecords();
        return ResponseEntity.ok(records);
    }

    @PostMapping("/add")
    public ResponseEntity<CoinRecordDTO> addRecord(@RequestBody AddRecordRequest request) {
        CoinRecordDTO record = coinRecordService.addRecord(request.getBalance());
        return ResponseEntity.ok(record);
    }

    public static class AddRecordRequest {
        private Long balance;

        public Long getBalance() {
            return balance;
        }

        public void setBalance(Long balance) {
            this.balance = balance;
        }
    }
}
