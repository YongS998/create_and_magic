package com.createmagic.cointracker.controller;

import com.createmagic.cointracker.dto.BaitBallRecipeDTO;
import com.createmagic.cointracker.service.BaitBallRecipeService;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import java.util.List;

@RestController
@RequestMapping("/api/bait-ball-recipe")
@RequiredArgsConstructor
public class BaitBallRecipeController {

    private final BaitBallRecipeService baitBallRecipeService;

    @GetMapping("/list")
    public ResponseEntity<List<BaitBallRecipeDTO>> listAll() {
        return ResponseEntity.ok(baitBallRecipeService.listAll());
    }
}
