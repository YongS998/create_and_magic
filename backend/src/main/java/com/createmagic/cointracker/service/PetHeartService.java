package com.createmagic.cointracker.service;

import cn.dev33.satoken.stp.StpUtil;
import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.createmagic.cointracker.dto.PetHeartDTO;
import com.createmagic.cointracker.entity.PetHeart;
import com.createmagic.cointracker.mapper.PetHeartMapper;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;

import java.time.LocalDate;
import java.time.format.DateTimeFormatter;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.stream.Collectors;

@Service
@RequiredArgsConstructor
public class PetHeartService {

    private final PetHeartMapper petHeartMapper;

    public List<PetHeartDTO> listAll(String characterName, String dateStr) {
        Long userId = StpUtil.getLoginIdAsLong();
        LambdaQueryWrapper<PetHeart> wrapper = new LambdaQueryWrapper<>();
        wrapper.eq(PetHeart::getUserId, userId)
                .eq(PetHeart::getDeleted, 0);
        if (characterName != null && !characterName.isEmpty()) {
            wrapper.like(PetHeart::getCharacterName, characterName);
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

        Map<String, Integer> charCount = records.stream()
                .collect(Collectors.groupingBy(
                        PetHeart::getCharacterName,
                        Collectors.summingInt(PetHeart::getCount)));

        return charCount.entrySet().stream()
                .sorted((a, b) -> b.getValue().compareTo(a.getValue()))
                .map(entry -> {
                    Map<String, Object> map = new LinkedHashMap<>();
                    map.put("characterName", entry.getKey());
                    map.put("count", entry.getValue());
                    return map;
                })
                .toList();
    }

    public PetHeartDTO create(PetHeartDTO dto) {
        Long userId = StpUtil.getLoginIdAsLong();
        LocalDate date = LocalDate.parse(dto.getDate());
        String characterName = dto.getCharacterName();
        int addCount = dto.getCount() != null ? dto.getCount() : 1;

        LambdaQueryWrapper<PetHeart> wrapper = new LambdaQueryWrapper<>();
        wrapper.eq(PetHeart::getUserId, userId)
                .eq(PetHeart::getCharacterName, characterName)
                .eq(PetHeart::getDate, date)
                .eq(PetHeart::getDeleted, 0);
        PetHeart existing = petHeartMapper.selectOne(wrapper);

        if (existing != null) {
            existing.setCount(existing.getCount() + addCount);
            petHeartMapper.updateById(existing);
            return convertToDTO(existing);
        }

        PetHeart record = new PetHeart();
        record.setUserId(userId);
        record.setDate(date);
        record.setCharacterName(characterName);
        record.setCount(addCount);
        record.setAccountRemark(dto.getAccountRemark());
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
        dto.setCharacterName(record.getCharacterName());
        dto.setCount(record.getCount());
        dto.setAccountRemark(record.getAccountRemark());
        dto.setCreatedAt(record.getCreatedAt().format(DateTimeFormatter.ofPattern("yyyy-MM-dd HH:mm:ss")));
        return dto;
    }
}
