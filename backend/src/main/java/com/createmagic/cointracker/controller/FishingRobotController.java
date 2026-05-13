package com.createmagic.cointracker.controller;

import com.createmagic.cointracker.dto.FishingRobotRecordDTO;
import com.createmagic.cointracker.service.FishingRobotService;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/fishing-robot")
@RequiredArgsConstructor
public class FishingRobotController {

    private final FishingRobotService fishingRobotService;

    @GetMapping("/list")
    public ResponseEntity<List<FishingRobotRecordDTO>> listByUser() {
        return ResponseEntity.ok(fishingRobotService.listByUser());
    }

    @PostMapping("/create")
    public ResponseEntity<FishingRobotRecordDTO> create(@RequestBody FishingRobotRecordDTO dto) {
        return ResponseEntity.ok(fishingRobotService.create(dto));
    }

    @DeleteMapping("/delete/{id}")
    public ResponseEntity<String> delete(@PathVariable Long id) {
        fishingRobotService.delete(id);
        return ResponseEntity.ok("删除成功");
    }
}
