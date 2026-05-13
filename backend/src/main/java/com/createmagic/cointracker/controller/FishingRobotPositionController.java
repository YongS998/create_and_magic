package com.createmagic.cointracker.controller;

import com.createmagic.cointracker.dto.FishingRobotPositionDTO;
import com.createmagic.cointracker.service.FishingRobotPositionService;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/fishing-robot-position")
@RequiredArgsConstructor
public class FishingRobotPositionController {

    private final FishingRobotPositionService positionService;

    @GetMapping("/list")
    public ResponseEntity<List<FishingRobotPositionDTO>> listAll() {
        return ResponseEntity.ok(positionService.listAll());
    }

    @PostMapping("/create")
    public ResponseEntity<FishingRobotPositionDTO> create(@RequestBody FishingRobotPositionDTO dto) {
        return ResponseEntity.ok(positionService.create(dto));
    }

    @PutMapping("/update")
    public ResponseEntity<FishingRobotPositionDTO> update(@RequestBody FishingRobotPositionDTO dto) {
        return ResponseEntity.ok(positionService.update(dto));
    }

    @DeleteMapping("/delete/{id}")
    public ResponseEntity<String> delete(@PathVariable Long id) {
        positionService.delete(id);
        return ResponseEntity.ok("删除成功");
    }
}
