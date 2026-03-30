package com.createmagic.cointracker.controller;

import com.createmagic.cointracker.dto.FurnaceCategoryDTO;
import com.createmagic.cointracker.service.FurnaceCategoryService;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/furnace-category")
@RequiredArgsConstructor
public class FurnaceCategoryController {

    private final FurnaceCategoryService furnaceCategoryService;

    @GetMapping("/list")
    public ResponseEntity<List<FurnaceCategoryDTO>> listAll() {
        return ResponseEntity.ok(furnaceCategoryService.listAll());
    }

    @PostMapping("/create")
    public ResponseEntity<FurnaceCategoryDTO> create(@RequestBody FurnaceCategoryDTO dto) {
        return ResponseEntity.ok(furnaceCategoryService.create(dto));
    }

    @PutMapping("/update")
    public ResponseEntity<FurnaceCategoryDTO> update(@RequestBody FurnaceCategoryDTO dto) {
        return ResponseEntity.ok(furnaceCategoryService.update(dto));
    }

    @DeleteMapping("/delete/{id}")
    public ResponseEntity<String> delete(@PathVariable Long id) {
        furnaceCategoryService.delete(id);
        return ResponseEntity.ok("删除成功");
    }
}
