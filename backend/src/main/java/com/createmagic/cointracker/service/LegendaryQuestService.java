package com.createmagic.cointracker.service;

import cn.dev33.satoken.stp.StpUtil;
import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.createmagic.cointracker.dto.LegendaryQuestDTO;
import com.createmagic.cointracker.entity.GameCharacter;
import com.createmagic.cointracker.entity.LegendaryQuest;
import com.createmagic.cointracker.mapper.GameCharacterMapper;
import com.createmagic.cointracker.mapper.LegendaryQuestMapper;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;

import com.createmagic.cointracker.dto.GameCharacterDTO;
import com.createmagic.cointracker.entity.GameCharacter;

import java.time.LocalDate;
import java.time.format.DateTimeFormatter;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.stream.Collectors;

@Service
@RequiredArgsConstructor
public class LegendaryQuestService {

    private final LegendaryQuestMapper legendaryQuestMapper;
    private final GameCharacterMapper gameCharacterMapper;

    public List<LegendaryQuestDTO> listAll(Long characterId, String dateStr) {
        Long userId = StpUtil.getLoginIdAsLong();
        LambdaQueryWrapper<LegendaryQuest> wrapper = new LambdaQueryWrapper<>();
        wrapper.eq(LegendaryQuest::getUserId, userId)
                .eq(LegendaryQuest::getDeleted, 0);
        if (characterId != null) {
            wrapper.eq(LegendaryQuest::getCharacterId, characterId);
        }
        if (dateStr != null && !dateStr.isEmpty()) {
            wrapper.eq(LegendaryQuest::getDate, LocalDate.parse(dateStr));
        }
        wrapper.orderByDesc(LegendaryQuest::getDate)
                .orderByDesc(LegendaryQuest::getCreatedAt);
        List<LegendaryQuest> quests = legendaryQuestMapper.selectList(wrapper);
        return quests.stream().map(this::convertToDTO).toList();
    }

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

    public Map<String, Object> getLastAppearance() {
        Long userId = StpUtil.getLoginIdAsLong();
        LambdaQueryWrapper<LegendaryQuest> wrapper = new LambdaQueryWrapper<>();
        wrapper.eq(LegendaryQuest::getUserId, userId)
                .eq(LegendaryQuest::getDeleted, 0)
                .orderByDesc(LegendaryQuest::getDate)
                .last("LIMIT 1");
        LegendaryQuest quest = legendaryQuestMapper.selectOne(wrapper);

        Map<String, Object> result = new LinkedHashMap<>();
        if (quest == null) {
            result.put("hasRecord", false);
            result.put("daysAgo", 0);
            result.put("lastDate", null);
        } else {
            long daysAgo = java.time.temporal.ChronoUnit.DAYS.between(quest.getDate(), LocalDate.now());
            result.put("hasRecord", daysAgo >= 1);
            result.put("daysAgo", daysAgo);
            result.put("lastDate", quest.getDate().format(DateTimeFormatter.ISO_LOCAL_DATE));
        }
        return result;
    }

    public List<GameCharacterDTO> getCharactersWithoutLegendary() {
        Long userId = StpUtil.getLoginIdAsLong();

        // Get all characters for the user
        List<GameCharacter> allCharacters = gameCharacterMapper.selectList(
                new LambdaQueryWrapper<GameCharacter>()
                        .eq(GameCharacter::getUserId, userId)
                        .eq(GameCharacter::getDeleted, 0));

        // Get character IDs that have appeared in legendary quests
        List<Long> appearedCharacterIds = legendaryQuestMapper.selectList(
                new LambdaQueryWrapper<LegendaryQuest>()
                        .eq(LegendaryQuest::getUserId, userId)
                        .eq(LegendaryQuest::getDeleted, 0)
                        .select(LegendaryQuest::getCharacterId))
                .stream()
                .map(LegendaryQuest::getCharacterId)
                .distinct()
                .toList();

        Set<Long> appearedSet = Set.copyOf(appearedCharacterIds);

        // Filter characters that have NOT appeared in legendary quests
        return allCharacters.stream()
                .filter(c -> !appearedSet.contains(c.getId()))
                .map(c -> {
                    GameCharacterDTO dto = new GameCharacterDTO();
                    dto.setId(c.getId());
                    dto.setName(c.getName());
                    return dto;
                })
                .toList();
    }

    public List<Map<String, Object>> getCharacterRanking() {
        Long userId = StpUtil.getLoginIdAsLong();
        LambdaQueryWrapper<LegendaryQuest> wrapper = new LambdaQueryWrapper<>();
        wrapper.eq(LegendaryQuest::getUserId, userId)
                .eq(LegendaryQuest::getDeleted, 0);
        List<LegendaryQuest> quests = legendaryQuestMapper.selectList(wrapper);

        Map<Long, Long> charCount = quests.stream()
                .collect(Collectors.groupingBy(
                        LegendaryQuest::getCharacterId,
                        Collectors.counting()
                ));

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

    public LegendaryQuestDTO create(LegendaryQuestDTO dto) {
        Long userId = StpUtil.getLoginIdAsLong();

        GameCharacter character = gameCharacterMapper.selectById(dto.getCharacterId());
        if (character == null || !character.getUserId().equals(userId)) {
            throw new RuntimeException("角色不存在或无权使用");
        }

        LegendaryQuest quest = new LegendaryQuest();
        quest.setUserId(userId);
        quest.setCharacterId(dto.getCharacterId());
        quest.setDate(LocalDate.parse(dto.getDate()));
        quest.setQuestName(dto.getQuestName());
        quest.setAccountRemark(dto.getAccountRemark());
        quest.setDispatched(dto.getDispatched() != null ? dto.getDispatched() : 0);
        quest.setNextCharacterId(dto.getNextCharacterId());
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

    public void updateDispatch(Long id, Integer dispatched, Long nextCharacterId) {
        Long userId = StpUtil.getLoginIdAsLong();
        LegendaryQuest quest = legendaryQuestMapper.selectById(id);
        if (quest != null && quest.getUserId().equals(userId)) {
            quest.setDispatched(dispatched);
            quest.setNextCharacterId(nextCharacterId);
            legendaryQuestMapper.updateById(quest);
        }
    }

    private LegendaryQuestDTO convertToDTO(LegendaryQuest quest) {
        LegendaryQuestDTO dto = new LegendaryQuestDTO();
        dto.setId(quest.getId());
        dto.setDate(quest.getDate().format(DateTimeFormatter.ISO_LOCAL_DATE));
        dto.setQuestName(quest.getQuestName());
        dto.setCharacterId(quest.getCharacterId());
        dto.setAccountRemark(quest.getAccountRemark());
        dto.setDispatched(quest.getDispatched());
        dto.setCreatedAt(quest.getCreatedAt().format(DateTimeFormatter.ofPattern("yyyy-MM-dd HH:mm:ss")));
        dto.setNextCharacterId(quest.getNextCharacterId());
        if (quest.getNextCharacterId() != null) {
            GameCharacter nextChar = gameCharacterMapper.selectById(quest.getNextCharacterId());
            if (nextChar != null) {
                dto.setNextCharacterName(nextChar.getName());
            }
        }
        GameCharacter character = gameCharacterMapper.selectById(quest.getCharacterId());
        if (character != null) {
            dto.setCharacterName(character.getName());
        }
        return dto;
    }
}
