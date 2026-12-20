package com.createmagic.cointracker.service;

import cn.dev33.satoken.stp.StpUtil;
import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.createmagic.cointracker.dto.UserNoteDTO;
import com.createmagic.cointracker.entity.UserNote;
import com.createmagic.cointracker.mapper.UserNoteMapper;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;

import java.time.format.DateTimeFormatter;
import java.util.List;

@Service
@RequiredArgsConstructor
public class UserNoteService {

    private final UserNoteMapper userNoteMapper;

    public List<UserNoteDTO> listNotes() {
        Long userId = StpUtil.getLoginIdAsLong();
        LambdaQueryWrapper<UserNote> wrapper = new LambdaQueryWrapper<>();
        wrapper.eq(UserNote::getUserId, userId)
                .eq(UserNote::getDeleted, 0)
                .orderByDesc(UserNote::getCreatedAt);
        List<UserNote> notes = userNoteMapper.selectList(wrapper);
        return notes.stream().map(this::convertToDTO).toList();
    }

    public UserNoteDTO createNote(UserNoteDTO dto) {
        Long userId = StpUtil.getLoginIdAsLong();
        UserNote note = new UserNote();
        note.setUserId(userId);
        note.setContent(dto.getContent());
        userNoteMapper.insert(note);
        return convertToDTO(note);
    }

    public UserNoteDTO updateNote(Long id, UserNoteDTO dto) {
        Long userId = StpUtil.getLoginIdAsLong();
        UserNote note = userNoteMapper.selectById(id);
        if (note == null || !note.getUserId().equals(userId)) {
            return null;
        }
        note.setContent(dto.getContent());
        userNoteMapper.updateById(note);
        return convertToDTO(note);
    }

    public void deleteNote(Long id) {
        Long userId = StpUtil.getLoginIdAsLong();
        UserNote note = userNoteMapper.selectById(id);
        if (note != null && note.getUserId().equals(userId)) {
            userNoteMapper.deleteById(id);
        }
    }

    private UserNoteDTO convertToDTO(UserNote note) {
        UserNoteDTO dto = new UserNoteDTO();
        dto.setId(note.getId());
        dto.setContent(note.getContent());
        dto.setCreatedAt(note.getCreatedAt().format(DateTimeFormatter.ofPattern("yyyy-MM-dd HH:mm:ss")));
        return dto;
    }
}
