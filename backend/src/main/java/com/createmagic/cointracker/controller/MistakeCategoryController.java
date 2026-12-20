package com.createmagic.cointracker.controller;

import com.createmagic.cointracker.dto.MistakeCategoryDTO;
import com.createmagic.cointracker.service.MistakeCategoryService;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/mistake-category")
@RequiredArgsConstructor
public class MistakeCategoryController {

    private final MistakeCategoryService mistakeCategoryService;

    @GetMapping("/list")
    public ResponseEntity<List<MistakeCategoryDTO>> listAll() {
        return ResponseEntity.ok(mistakeCategoryService.listAll());
    }

    @PostMapping("/create")
    public ResponseEntity<MistakeCategoryDTO> create(@RequestBody MistakeCategoryDTO dto) {
        return ResponseEntity.ok(mistakeCategoryService.create(dto));
    }

    @PutMapping("/update")
    public ResponseEntity<MistakeCategoryDTO> update(@RequestBody MistakeCategoryDTO dto) {
        return ResponseEntity.ok(mistakeCategoryService.update(dto));
    }

    @DeleteMapping("/delete/{id}")
    public ResponseEntity<String> delete(@PathVariable Long id) {
        mistakeCategoryService.delete(id);
        return ResponseEntity.ok("删除成功");
    }
}
