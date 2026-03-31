package com.createmagic.cointracker.controller;

import com.createmagic.cointracker.dto.GameGoalDTO;
import com.createmagic.cointracker.service.GameGoalService;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/goal")
@RequiredArgsConstructor
public class GameGoalController {

    private final GameGoalService gameGoalService;

    @GetMapping("/list")
    public ResponseEntity<List<GameGoalDTO>> listGoals() {
        return ResponseEntity.ok(gameGoalService.listGoals());
    }

    @PostMapping("/create")
    public ResponseEntity<GameGoalDTO> createGoal(@RequestBody GameGoalDTO dto) {
        return ResponseEntity.ok(gameGoalService.createGoal(dto));
    }

    @PutMapping("/update/{id}")
    public ResponseEntity<GameGoalDTO> updateGoal(@PathVariable Long id, @RequestBody GameGoalDTO dto) {
        GameGoalDTO result = gameGoalService.updateGoal(id, dto);
        if (result == null) {
            return ResponseEntity.notFound().build();
        }
        return ResponseEntity.ok(result);
    }

    @DeleteMapping("/delete/{id}")
    public ResponseEntity<String> deleteGoal(@PathVariable Long id) {
        gameGoalService.deleteGoal(id);
        return ResponseEntity.ok("删除成功");
    }

    @PostMapping("/prediction")
    public ResponseEntity<String> predictGoal(){
        String result = gameGoalService.predictGoal();
        return ResponseEntity.ok(result);
    }
}
