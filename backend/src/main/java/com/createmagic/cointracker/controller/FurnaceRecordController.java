package com.createmagic.cointracker.controller;

import com.createmagic.cointracker.dto.FurnaceRecordDTO;
import com.createmagic.cointracker.service.FurnaceRecordService;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.Map;

@RestController
@RequestMapping("/api/furnace-record")
@RequiredArgsConstructor
public class FurnaceRecordController {

    private final FurnaceRecordService furnaceRecordService;

    @GetMapping("/list")
    public ResponseEntity<List<FurnaceRecordDTO>> listByCategory(
            @RequestParam(required = false) Long categoryId) {
        return ResponseEntity.ok(furnaceRecordService.listByCategory(categoryId));
    }

    @GetMapping("/grouped")
    public ResponseEntity<List<Map<String, Object>>> listGroupedByCategory() {
        return ResponseEntity.ok(furnaceRecordService.listGroupedByCategory());
    }

    @PostMapping("/create")
    public ResponseEntity<FurnaceRecordDTO> create(@RequestBody FurnaceRecordDTO dto) {
        return ResponseEntity.ok(furnaceRecordService.create(dto));
    }

    @PutMapping("/update")
    public ResponseEntity<FurnaceRecordDTO> update(@RequestBody FurnaceRecordDTO dto) {
        return ResponseEntity.ok(furnaceRecordService.update(dto));
    }

    @DeleteMapping("/delete/{id}")
    public ResponseEntity<String> delete(@PathVariable Long id) {
        furnaceRecordService.delete(id);
        return ResponseEntity.ok("删除成功");
    }
}
