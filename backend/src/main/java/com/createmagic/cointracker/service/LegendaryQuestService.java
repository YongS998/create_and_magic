package com.createmagic.cointracker.service;

import cn.dev33.satoken.stp.StpUtil;
import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.createmagic.cointracker.dto.LegendaryQuestDTO;
import com.createmagic.cointracker.entity.LegendaryQuest;
import com.createmagic.cointracker.mapper.LegendaryQuestMapper;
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
public class LegendaryQuestService {

    private final LegendaryQuestMapper legendaryQuestMapper;

    public List<LegendaryQuestDTO> listByDate(String dateStr) {
        Long userId = StpUtil.getLoginIdAsLong();
        LocalDate date = LocalDate.parse(dateStr);
        LambdaQueryWrapper<LegendaryQuest> wrapper = new LambdaQueryWrapper<>();
        wrapper.eq(LegendaryQuest::getUserId, userId)
                .eq(LegendaryQuest::getDate, date)
                .eq(LegendaryQuest::getDeleted, 0)
                .orderByDesc(LegendaryQuest::getCreatedAt);
        List<LegendaryQuest> quests = legendaryQuestMapper.selectList(wrapper);
        return quests.stream().map(this::convertToDTO).toList();
    }

    public List<LegendaryQuestDTO> listAll(String characterName, String dateStr) {
        Long userId = StpUtil.getLoginIdAsLong();
        LambdaQueryWrapper<LegendaryQuest> wrapper = new LambdaQueryWrapper<>();
        wrapper.eq(LegendaryQuest::getUserId, userId)
                .eq(LegendaryQuest::getDeleted, 0);
        if (characterName != null && !characterName.isEmpty()) {
            wrapper.like(LegendaryQuest::getCharacterName, characterName);
        }
        if (dateStr != null && !dateStr.isEmpty()) {
            wrapper.eq(LegendaryQuest::getDate, LocalDate.parse(dateStr));
        }
        wrapper.orderByDesc(LegendaryQuest::getDate)
                .orderByDesc(LegendaryQuest::getCreatedAt);
        List<LegendaryQuest> quests = legendaryQuestMapper.selectList(wrapper);
        return quests.stream().map(this::convertToDTO).toList();
    }

    public List<Map<String, Object>> getDailyStats() {
        Long userId = StpUtil.getLoginIdAsLong();
        LambdaQueryWrapper<LegendaryQuest> wrapper = new LambdaQueryWrapper<>();
        wrapper.eq(LegendaryQuest::getUserId, userId)
                .eq(LegendaryQuest::getDeleted, 0)
                .orderByAsc(LegendaryQuest::getDate);
        List<LegendaryQuest> quests = legendaryQuestMapper.selectList(wrapper);

        Map<String, Long> dailyCount = quests.stream()
                .collect(Collectors.groupingBy(
                        q -> q.getDate().format(DateTimeFormatter.ISO_LOCAL_DATE),
                        LinkedHashMap::new,
                        Collectors.counting()
                ));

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
        LambdaQueryWrapper<LegendaryQuest> wrapper = new LambdaQueryWrapper<>();
        wrapper.eq(LegendaryQuest::getUserId, userId)
                .eq(LegendaryQuest::getDeleted, 0);
        List<LegendaryQuest> quests = legendaryQuestMapper.selectList(wrapper);

        Map<String, Long> characterCount = quests.stream()
                .collect(Collectors.groupingBy(
                        LegendaryQuest::getCharacterName,
                        Collectors.counting()
                ));

        return characterCount.entrySet().stream()
                .sorted((a, b) -> b.getValue().compareTo(a.getValue()))
                .map(entry -> {
                    Map<String, Object> map = new LinkedHashMap<>();
                    map.put("characterName", entry.getKey());
                    map.put("count", entry.getValue());
                    return map;
                })
                .toList();
    }

    public LegendaryQuestDTO create(LegendaryQuestDTO dto) {
        Long userId = StpUtil.getLoginIdAsLong();
        LegendaryQuest quest = new LegendaryQuest();
        quest.setUserId(userId);
        quest.setDate(LocalDate.parse(dto.getDate()));
        quest.setQuestName(dto.getQuestName());
        quest.setCharacterName(dto.getCharacterName());
        quest.setAccountRemark(dto.getAccountRemark());
        legendaryQuestMapper.insert(quest);
        return convertToDTO(quest);
    }

    public void delete(Long id) {
        Long userId = StpUtil.getLoginIdAsLong();
        LegendaryQuest quest = legendaryQuestMapper.selectById(id);
        if (quest != null && quest.getUserId().equals(userId)) {
            legendaryQuestMapper.deleteById(id);
        }
    }

    private LegendaryQuestDTO convertToDTO(LegendaryQuest quest) {
        LegendaryQuestDTO dto = new LegendaryQuestDTO();
        dto.setId(quest.getId());
        dto.setDate(quest.getDate().format(DateTimeFormatter.ISO_LOCAL_DATE));
        dto.setQuestName(quest.getQuestName());
        dto.setCharacterName(quest.getCharacterName());
        dto.setAccountRemark(quest.getAccountRemark());
        dto.setCreatedAt(quest.getCreatedAt().format(DateTimeFormatter.ofPattern("yyyy-MM-dd HH:mm:ss")));
        return dto;
    }
}
