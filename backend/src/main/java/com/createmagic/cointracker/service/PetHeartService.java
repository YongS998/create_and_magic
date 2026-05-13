package com.createmagic.cointracker.service;

import cn.dev33.satoken.stp.StpUtil;
import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.createmagic.cointracker.dto.PetHeartBatchDTO;
import com.createmagic.cointracker.dto.PetHeartDTO;
import com.createmagic.cointracker.entity.GameCharacter;
import com.createmagic.cointracker.entity.PetHeart;
import com.createmagic.cointracker.mapper.GameCharacterMapper;
import com.createmagic.cointracker.mapper.PetHeartMapper;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;

import java.time.LocalDate;
import java.time.format.DateTimeFormatter;
import java.util.*;
import java.util.stream.Collectors;

@Service
@RequiredArgsConstructor
public class PetHeartService {

    private final PetHeartMapper petHeartMapper;
    private final GameCharacterMapper gameCharacterMapper;

    public List<PetHeartDTO> listAll(Long characterId, String dateStr) {
        Long userId = StpUtil.getLoginIdAsLong();
        LambdaQueryWrapper<PetHeart> wrapper = new LambdaQueryWrapper<>();
        wrapper.eq(PetHeart::getUserId, userId)
                .eq(PetHeart::getDeleted, 0);
        if (characterId != null) {
            wrapper.eq(PetHeart::getCharacterId, characterId);
        }
        if (dateStr != null && !dateStr.isEmpty()) {
            wrapper.eq(PetHeart::getDate, LocalDate.parse(dateStr));
        }
        wrapper.orderByDesc(PetHeart::getDate)
                .orderByDesc(PetHeart::getCreatedAt);
        List<PetHeart> records = petHeartMapper.selectList(wrapper);
        return records.stream().map(this::convertToDTO).toList();
    }

    public List<Map<String, Object>> getDailyStats() {
        Long userId = StpUtil.getLoginIdAsLong();
        LambdaQueryWrapper<PetHeart> wrapper = new LambdaQueryWrapper<>();
        wrapper.eq(PetHeart::getUserId, userId)
                .eq(PetHeart::getDeleted, 0)
                .orderByAsc(PetHeart::getDate);
        List<PetHeart> records = petHeartMapper.selectList(wrapper);

        Map<String, Integer> dailyCount = records.stream()
                .collect(Collectors.groupingBy(
                        r -> r.getDate().format(DateTimeFormatter.ISO_LOCAL_DATE),
                        LinkedHashMap::new,
                        Collectors.summingInt(PetHeart::getCount)));

        return dailyCount.entrySet().stream()
                .map(entry -> {
                    Map<String, Object> map = new LinkedHashMap<>();
                    map.put("date", entry.getKey());
                    map.put("count", entry.getValue());
                    return map;
                })
                .toList();
    }

    public List<Map<String, Object>> getCharacterRanking() {
        Long userId = StpUtil.getLoginIdAsLong();
        LambdaQueryWrapper<PetHeart> wrapper = new LambdaQueryWrapper<>();
        wrapper.eq(PetHeart::getUserId, userId)
                .eq(PetHeart::getDeleted, 0);
        List<PetHeart> records = petHeartMapper.selectList(wrapper);

        Map<Long, Integer> charCount = records.stream()
                .collect(Collectors.groupingBy(
                        PetHeart::getCharacterId,
                        Collectors.summingInt(PetHeart::getCount)));

        // resolve character names
        List<GameCharacter> characters = gameCharacterMapper.selectList(
                new LambdaQueryWrapper<GameCharacter>()
                        .eq(GameCharacter::getUserId, userId)
                        .eq(GameCharacter::getDeleted, 0));
        Map<Long, String> idToName = characters.stream()
                .collect(Collectors.toMap(GameCharacter::getId, GameCharacter::getName));

        return charCount.entrySet().stream()
                .sorted((a, b) -> b.getValue().compareTo(a.getValue()))
                .map(entry -> {
                    Map<String, Object> map = new LinkedHashMap<>();
                    map.put("characterId", entry.getKey());
                    map.put("characterName", idToName.getOrDefault(entry.getKey(), "未知角色"));
                    map.put("count", entry.getValue());
                    return map;
                })
                .toList();
    }

    public List<PetHeartDTO> batchCreate(PetHeartBatchDTO dto) {
        Long userId = StpUtil.getLoginIdAsLong();
        LocalDate date = LocalDate.parse(dto.getDate());
        return dto.getRecords().stream()
                .map(r -> upsertHeart(userId, r.getCharacterId(), date,
                        r.getCount() != null ? r.getCount() : 1, r.getAccountRemark()))
                .collect(Collectors.toList());
    }

    public PetHeartDTO create(PetHeartDTO dto) {
        Long userId = StpUtil.getLoginIdAsLong();
        LocalDate date = LocalDate.parse(dto.getDate());
        int addCount = dto.getCount() != null ? dto.getCount() : 1;
        return upsertHeart(userId, dto.getCharacterId(), date, addCount, dto.getAccountRemark());
    }

    private PetHeartDTO upsertHeart(Long userId, Long characterId, LocalDate date, int count, String accountRemark) {
        LambdaQueryWrapper<PetHeart> wrapper = new LambdaQueryWrapper<>();
        wrapper.eq(PetHeart::getUserId, userId)
                .eq(PetHeart::getCharacterId, characterId)
                .eq(PetHeart::getDate, date)
                .eq(PetHeart::getDeleted, 0);
        PetHeart existing = petHeartMapper.selectOne(wrapper);

        if (existing != null) {
            existing.setCount(existing.getCount() + count);
            petHeartMapper.updateById(existing);
            return convertToDTO(existing);
        }

        PetHeart record = new PetHeart();
        record.setUserId(userId);
        record.setCharacterId(characterId);
        record.setDate(date);
        record.setCount(count);
        record.setAccountRemark(accountRemark);
        petHeartMapper.insert(record);
        return convertToDTO(record);
    }

    public void delete(Long id) {
        Long userId = StpUtil.getLoginIdAsLong();
        PetHeart record = petHeartMapper.selectById(id);
        if (record != null && record.getUserId().equals(userId)) {
            petHeartMapper.deleteById(id);
        }
    }

    private PetHeartDTO convertToDTO(PetHeart record) {
        PetHeartDTO dto = new PetHeartDTO();
        dto.setId(record.getId());
        dto.setDate(record.getDate().format(DateTimeFormatter.ISO_LOCAL_DATE));
        dto.setCharacterId(record.getCharacterId());
        dto.setCount(record.getCount());
        dto.setAccountRemark(record.getAccountRemark());
        dto.setCreatedAt(record.getCreatedAt().format(DateTimeFormatter.ofPattern("yyyy-MM-dd HH:mm:ss")));
        // resolve character name
        GameCharacter character = gameCharacterMapper.selectById(record.getCharacterId());
        if (character != null) {
            dto.setCharacterName(character.getName());
        }
        return dto;
    }
}
