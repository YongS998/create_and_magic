package com.createmagic.cointracker.controller;

import com.createmagic.cointracker.dto.CharacterDispatchPeriodDTO;
import com.createmagic.cointracker.dto.GameCharacterDTO;
import com.createmagic.cointracker.service.CharacterDispatchPeriodService;
import com.createmagic.cointracker.service.GameCharacterService;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.Map;

@RestController
@RequestMapping("/api/character")
@RequiredArgsConstructor
public class GameCharacterController {

    private final GameCharacterService gameCharacterService;
    private final CharacterDispatchPeriodService characterDispatchPeriodService;

    @GetMapping("/list")
    public ResponseEntity<List<GameCharacterDTO>> listAll() {
        return ResponseEntity.ok(gameCharacterService.listAll());
    }

    @PostMapping("/create")
    public ResponseEntity<GameCharacterDTO> create(@RequestBody GameCharacterDTO dto) {
        return ResponseEntity.ok(gameCharacterService.create(dto));
    }

    @PutMapping("/update")
    public ResponseEntity<GameCharacterDTO> update(@RequestBody GameCharacterDTO dto) {
        return ResponseEntity.ok(gameCharacterService.update(dto));
    }

    @DeleteMapping("/delete/{id}")
    public ResponseEntity<String> delete(@PathVariable Long id) {
        gameCharacterService.delete(id);
        return ResponseEntity.ok("删除成功");
    }

    // ---------------- 派遣期 ----------------

    @GetMapping("/dispatch-periods")
    public ResponseEntity<List<CharacterDispatchPeriodDTO>> listDispatchPeriods() {
        return ResponseEntity.ok(characterDispatchPeriodService.listAll());
    }

    @PostMapping("/dispatch-period")
    public ResponseEntity<CharacterDispatchPeriodDTO> createDispatchPeriod(@RequestBody CharacterDispatchPeriodDTO dto) {
        return ResponseEntity.ok(characterDispatchPeriodService.create(dto));
    }

    @PutMapping("/dispatch-period/{id}")
    public ResponseEntity<CharacterDispatchPeriodDTO> updateDispatchPeriod(@PathVariable Long id,
                                                                          @RequestBody CharacterDispatchPeriodDTO dto) {
        dto.setId(id);
        return ResponseEntity.ok(characterDispatchPeriodService.update(dto));
    }

    @DeleteMapping("/dispatch-period/{id}")
    public ResponseEntity<String> deleteDispatchPeriod(@PathVariable Long id) {
        characterDispatchPeriodService.delete(id);
        return ResponseEntity.ok("删除成功");
    }

    @PostMapping("/dispatch-period/batch")
    public ResponseEntity<Map<String, Object>> batchCreateDispatchPeriod(@RequestBody CharacterDispatchPeriodDTO dto) {
        return ResponseEntity.ok(characterDispatchPeriodService.batchCreate(dto));
    }
}
