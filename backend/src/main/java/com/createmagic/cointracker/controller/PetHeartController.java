package com.createmagic.cointracker.controller;

import com.createmagic.cointracker.dto.PetHeartDTO;
import com.createmagic.cointracker.service.PetHeartService;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.Map;

@RestController
@RequestMapping("/api/pet-heart")
@RequiredArgsConstructor
public class PetHeartController {

    private final PetHeartService petHeartService;

    @GetMapping("/list")
    public ResponseEntity<List<PetHeartDTO>> listAll(
            @RequestParam(required = false) String characterName,
            @RequestParam(required = false) String date) {
        return ResponseEntity.ok(petHeartService.listAll(characterName, date));
    }

    @GetMapping("/daily-stats")
    public ResponseEntity<List<Map<String, Object>>> getDailyStats() {
        return ResponseEntity.ok(petHeartService.getDailyStats());
    }

    @GetMapping("/character-ranking")
    public ResponseEntity<List<Map<String, Object>>> getCharacterRanking() {
        return ResponseEntity.ok(petHeartService.getCharacterRanking());
    }

    @PostMapping("/create")
    public ResponseEntity<PetHeartDTO> create(@RequestBody PetHeartDTO dto) {
        return ResponseEntity.ok(petHeartService.create(dto));
    }

    @DeleteMapping("/delete/{id}")
    public ResponseEntity<String> delete(@PathVariable Long id) {
        petHeartService.delete(id);
        return ResponseEntity.ok("删除成功");
    }
}
