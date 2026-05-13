package com.createmagic.cointracker.controller;

import com.createmagic.cointracker.dto.GameCharacterDTO;
import com.createmagic.cointracker.service.GameCharacterService;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/character")
@RequiredArgsConstructor
public class GameCharacterController {

    private final GameCharacterService gameCharacterService;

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
}
