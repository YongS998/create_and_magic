package com.createmagic.cointracker.controller;

import com.createmagic.cointracker.dto.CombatMistakeDTO;
import com.createmagic.cointracker.service.CombatMistakeService;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.Map;

@RestController
@RequestMapping("/api/combat-mistake")
@RequiredArgsConstructor
public class CombatMistakeController {

    private final CombatMistakeService combatMistakeService;

    @GetMapping("/list")
    public ResponseEntity<List<CombatMistakeDTO>> listAll(
            @RequestParam(required = false) Long categoryId,
            @RequestParam(required = false) Integer status,
            @RequestParam(required = false) String startDate,
            @RequestParam(required = false) String endDate) {
        return ResponseEntity.ok(combatMistakeService.listAll(categoryId, status, startDate, endDate));
    }

    @GetMapping("/detail/{id}")
    public ResponseEntity<CombatMistakeDTO> getDetail(@PathVariable Long id) {
        CombatMistakeDTO dto = combatMistakeService.getDetail(id);
        if (dto == null) {
            return ResponseEntity.notFound().build();
        }
        return ResponseEntity.ok(dto);
    }

    @PostMapping("/create")
    public ResponseEntity<CombatMistakeDTO> create(@RequestBody CombatMistakeDTO dto) {
        return ResponseEntity.ok(combatMistakeService.create(dto));
    }

    @PutMapping("/update/{id}")
    public ResponseEntity<CombatMistakeDTO> update(@PathVariable Long id, @RequestBody CombatMistakeDTO dto) {
        return ResponseEntity.ok(combatMistakeService.update(id, dto));
    }

    @DeleteMapping("/delete/{id}")
    public ResponseEntity<String> delete(@PathVariable Long id) {
        combatMistakeService.delete(id);
        return ResponseEntity.ok("删除成功");
    }

    @GetMapping("/stats")
    public ResponseEntity<Map<String, Object>> getStats() {
        return ResponseEntity.ok(combatMistakeService.getStats());
    }
}
