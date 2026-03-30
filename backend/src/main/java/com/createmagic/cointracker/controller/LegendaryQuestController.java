package com.createmagic.cointracker.controller;

import com.createmagic.cointracker.dto.LegendaryQuestDTO;
import com.createmagic.cointracker.service.LegendaryQuestService;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.Map;

@RestController
@RequestMapping("/api/legendary")
@RequiredArgsConstructor
public class LegendaryQuestController {

    private final LegendaryQuestService legendaryQuestService;

    @GetMapping("/list")
    public ResponseEntity<List<LegendaryQuestDTO>> listAll(
            @RequestParam(required = false) String characterName,
            @RequestParam(required = false) String date) {
        return ResponseEntity.ok(legendaryQuestService.listAll(characterName, date));
    }

    @GetMapping("/list/{date}")
    public ResponseEntity<List<LegendaryQuestDTO>> listByDate(@PathVariable String date) {
        return ResponseEntity.ok(legendaryQuestService.listByDate(date));
    }

    @GetMapping("/daily-stats")
    public ResponseEntity<List<Map<String, Object>>> getDailyStats() {
        return ResponseEntity.ok(legendaryQuestService.getDailyStats());
    }

    @GetMapping("/character-ranking")
    public ResponseEntity<List<Map<String, Object>>> getCharacterRanking() {
        return ResponseEntity.ok(legendaryQuestService.getCharacterRanking());
    }

    @PostMapping("/create")
    public ResponseEntity<LegendaryQuestDTO> create(@RequestBody LegendaryQuestDTO dto) {
        return ResponseEntity.ok(legendaryQuestService.create(dto));
    }

    @DeleteMapping("/delete/{id}")
    public ResponseEntity<String> delete(@PathVariable Long id) {
        legendaryQuestService.delete(id);
        return ResponseEntity.ok("删除成功");
    }
}
