package com.createmagic.cointracker.controller;

import com.createmagic.cointracker.dto.UserNoteDTO;
import com.createmagic.cointracker.service.UserNoteService;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/note")
@RequiredArgsConstructor
public class UserNoteController {

    private final UserNoteService userNoteService;

    @GetMapping("/list")
    public ResponseEntity<List<UserNoteDTO>> listNotes() {
        return ResponseEntity.ok(userNoteService.listNotes());
    }

    @PostMapping("/create")
    public ResponseEntity<UserNoteDTO> createNote(@RequestBody UserNoteDTO dto) {
        return ResponseEntity.ok(userNoteService.createNote(dto));
    }

    @PutMapping("/update/{id}")
    public ResponseEntity<UserNoteDTO> updateNote(@PathVariable Long id, @RequestBody UserNoteDTO dto) {
        UserNoteDTO result = userNoteService.updateNote(id, dto);
        if (result == null) {
            return ResponseEntity.notFound().build();
        }
        return ResponseEntity.ok(result);
    }

    @DeleteMapping("/delete/{id}")
    public ResponseEntity<String> deleteNote(@PathVariable Long id) {
        userNoteService.deleteNote(id);
        return ResponseEntity.ok("删除成功");
    }
}
