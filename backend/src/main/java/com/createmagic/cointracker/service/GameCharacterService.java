package com.createmagic.cointracker.service;

import cn.dev33.satoken.stp.StpUtil;
import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.createmagic.cointracker.dto.GameCharacterDTO;
import com.createmagic.cointracker.entity.GameCharacter;
import com.createmagic.cointracker.mapper.GameCharacterMapper;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;

import java.time.format.DateTimeFormatter;
import java.util.List;

@Service
@RequiredArgsConstructor
public class GameCharacterService {

    private final GameCharacterMapper gameCharacterMapper;

    public List<GameCharacterDTO> listAll() {
        Long userId = StpUtil.getLoginIdAsLong();
        LambdaQueryWrapper<GameCharacter> wrapper = new LambdaQueryWrapper<>();
        wrapper.eq(GameCharacter::getUserId, userId)
                .eq(GameCharacter::getDeleted, 0)
                .orderByAsc(GameCharacter::getSort);
        return gameCharacterMapper.selectList(wrapper).stream()
                .map(this::convertToDTO)
                .toList();
    }

    public GameCharacterDTO create(GameCharacterDTO dto) {
        Long userId = StpUtil.getLoginIdAsLong();
        LambdaQueryWrapper<GameCharacter> wrapper = new LambdaQueryWrapper<GameCharacter>().eq(GameCharacter::getUserId, userId);
        Long count = gameCharacterMapper.selectCount(wrapper);
        if (count == null || count <= 0){
            count = 0L;
        }
        GameCharacter character = new GameCharacter();
        character.setUserId(userId);
        character.setName(dto.getName());
        character.setSort(count.intValue());
        gameCharacterMapper.insert(character);
        return convertToDTO(character);
    }

    public GameCharacterDTO update(GameCharacterDTO dto) {
        Long userId = StpUtil.getLoginIdAsLong();
        GameCharacter character = gameCharacterMapper.selectById(dto.getId());
        if (character == null || !character.getUserId().equals(userId)) {
            throw new RuntimeException("角色不存在或无权修改");
        }
        if (dto.getName() != null) {
            character.setName(dto.getName());
        }
        gameCharacterMapper.updateById(character);
        return convertToDTO(character);
    }

    public void delete(Long id) {
        Long userId = StpUtil.getLoginIdAsLong();
        GameCharacter character = gameCharacterMapper.selectById(id);
        if (character != null && character.getUserId().equals(userId)) {
            gameCharacterMapper.deleteById(id);
        }
    }

    private GameCharacterDTO convertToDTO(GameCharacter character) {
        GameCharacterDTO dto = new GameCharacterDTO();
        dto.setId(character.getId());
        dto.setUserId(character.getUserId());
        dto.setName(character.getName());
        dto.setCreatedAt(character.getCreatedAt().format(DateTimeFormatter.ofPattern("yyyy-MM-dd HH:mm:ss")));
        dto.setUpdatedAt(character.getUpdatedAt().format(DateTimeFormatter.ofPattern("yyyy-MM-dd HH:mm:ss")));
        return dto;
    }
}
