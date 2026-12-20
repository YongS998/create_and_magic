package com.createmagic.cointracker.service;

import cn.dev33.satoken.stp.StpUtil;
import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.createmagic.cointracker.dto.CharacterDispatchPeriodDTO;
import com.createmagic.cointracker.entity.CharacterDispatchPeriod;
import com.createmagic.cointracker.entity.GameCharacter;
import com.createmagic.cointracker.mapper.CharacterDispatchPeriodMapper;
import com.createmagic.cointracker.mapper.GameCharacterMapper;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;

import java.time.LocalDate;
import java.time.format.DateTimeFormatter;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.stream.Collectors;

/**
 * 角色派遣期：记录"哪个角色从哪段日期开始在派遣"。
 * 停用 = 填结束日期；重新启用 = 再新增一段（不改旧段，历史月份的统计口径才不会变）。
 */
@Service
@RequiredArgsConstructor
public class CharacterDispatchPeriodService {

    private static final DateTimeFormatter DATE_FMT = DateTimeFormatter.ISO_LOCAL_DATE;

    private final CharacterDispatchPeriodMapper dispatchPeriodMapper;
    private final GameCharacterMapper gameCharacterMapper;

    public List<CharacterDispatchPeriodDTO> listAll() {
        Long userId = StpUtil.getLoginIdAsLong();
        List<CharacterDispatchPeriod> periods = selectPeriods(userId);
        Map<Long, String> idToName = characterNames(userId);
        return periods.stream().map(p -> convertToDTO(p, idToName)).toList();
    }

    public CharacterDispatchPeriodDTO create(CharacterDispatchPeriodDTO dto) {
        Long userId = StpUtil.getLoginIdAsLong();
        requireOwnedCharacter(userId, dto.getCharacterId());
        LocalDate start = parseRequired(dto.getStartDate(), "开始日期不能为空");
        LocalDate end = parseOptional(dto.getEndDate());
        if (end != null && end.isBefore(start)) {
            throw new RuntimeException("结束日期不能早于开始日期");
        }
        checkOverlap(userId, dto.getCharacterId(), start, end, null);
        CharacterDispatchPeriod period = new CharacterDispatchPeriod();
        period.setUserId(userId);
        period.setCharacterId(dto.getCharacterId());
        period.setStartDate(start);
        period.setEndDate(end);
        dispatchPeriodMapper.insert(period);
        return convertToDTO(period, characterNames(userId));
    }

    public CharacterDispatchPeriodDTO update(CharacterDispatchPeriodDTO dto) {
        Long userId = StpUtil.getLoginIdAsLong();
        CharacterDispatchPeriod period = requireOwnedPeriod(userId, dto.getId());
        LocalDate start = parseRequired(dto.getStartDate(), "开始日期不能为空");
        LocalDate end = parseOptional(dto.getEndDate());
        if (end != null && end.isBefore(start)) {
            throw new RuntimeException("结束日期不能早于开始日期");
        }
        checkOverlap(userId, period.getCharacterId(), start, end, period.getId());
        period.setStartDate(start);
        period.setEndDate(end);
        dispatchPeriodMapper.updateById(period);
        return convertToDTO(period, characterNames(userId));
    }

    public void delete(Long id) {
        Long userId = StpUtil.getLoginIdAsLong();
        CharacterDispatchPeriod period = dispatchPeriodMapper.selectById(id);
        if (period != null && period.getUserId().equals(userId)) {
            dispatchPeriodMapper.deleteById(id);
        }
    }

    /** 批量给多个角色设置同一段派遣期（已存在重叠段的角色会跳过） */
    public Map<String, Object> batchCreate(CharacterDispatchPeriodDTO dto) {
        Long userId = StpUtil.getLoginIdAsLong();
        if (dto.getCharacterIds() == null || dto.getCharacterIds().isEmpty()) {
            throw new RuntimeException("请先选择角色");
        }
        LocalDate start = parseRequired(dto.getStartDate(), "开始日期不能为空");
        LocalDate end = parseOptional(dto.getEndDate());
        if (end != null && end.isBefore(start)) {
            throw new RuntimeException("结束日期不能早于开始日期");
        }

        List<CharacterDispatchPeriod> existing = selectPeriods(userId);
        int created = 0;
        List<String> skipped = new ArrayList<>();
        Map<Long, String> idToName = characterNames(userId);

        for (Long characterId : dto.getCharacterIds()) {
            requireOwnedCharacter(userId, characterId);
            boolean overlap = existing.stream().anyMatch(p -> p.getCharacterId().equals(characterId)
                    && overlaps(p.getStartDate(), p.getEndDate(), start, end));
            if (overlap) {
                skipped.add(idToName.getOrDefault(characterId, "未知角色"));
                continue;
            }
            CharacterDispatchPeriod period = new CharacterDispatchPeriod();
            period.setUserId(userId);
            period.setCharacterId(characterId);
            period.setStartDate(start);
            period.setEndDate(end);
            dispatchPeriodMapper.insert(period);
            existing.add(period);
            created++;
        }

        Map<String, Object> result = new LinkedHashMap<>();
        result.put("created", created);
        result.put("skipped", skipped);
        return result;
    }

    // ---------------- helpers ----------------

    private List<CharacterDispatchPeriod> selectPeriods(Long userId) {
        return dispatchPeriodMapper.selectList(new LambdaQueryWrapper<CharacterDispatchPeriod>()
                .eq(CharacterDispatchPeriod::getUserId, userId)
                .eq(CharacterDispatchPeriod::getDeleted, 0)
                .orderByAsc(CharacterDispatchPeriod::getCharacterId)
                .orderByAsc(CharacterDispatchPeriod::getStartDate));
    }

    private Map<Long, String> characterNames(Long userId) {
        return gameCharacterMapper.selectList(new LambdaQueryWrapper<GameCharacter>()
                        .eq(GameCharacter::getUserId, userId)
                        .eq(GameCharacter::getDeleted, 0))
                .stream()
                .collect(Collectors.toMap(GameCharacter::getId, GameCharacter::getName, (a, b) -> a));
    }

    private void requireOwnedCharacter(Long userId, Long characterId) {
        if (characterId == null) {
            throw new RuntimeException("请选择角色");
        }
        GameCharacter character = gameCharacterMapper.selectById(characterId);
        if (character == null || !character.getUserId().equals(userId)) {
            throw new RuntimeException("角色不存在或无权使用");
        }
    }

    private CharacterDispatchPeriod requireOwnedPeriod(Long userId, Long id) {
        CharacterDispatchPeriod period = id == null ? null : dispatchPeriodMapper.selectById(id);
        if (period == null || !period.getUserId().equals(userId)) {
            throw new RuntimeException("派遣期不存在或无权修改");
        }
        return period;
    }

    private void checkOverlap(Long userId, Long characterId, LocalDate start, LocalDate end, Long excludeId) {
        boolean overlap = selectPeriods(userId).stream()
                .filter(p -> p.getCharacterId().equals(characterId))
                .filter(p -> excludeId == null || !p.getId().equals(excludeId))
                .anyMatch(p -> overlaps(p.getStartDate(), p.getEndDate(), start, end));
        if (overlap) {
            throw new RuntimeException("该角色已有重叠的派遣期，请先修改或删除原记录");
        }
    }

    private boolean overlaps(LocalDate aStart, LocalDate aEnd, LocalDate bStart, LocalDate bEnd) {
        LocalDate aMax = aEnd == null ? LocalDate.MAX : aEnd;
        LocalDate bMax = bEnd == null ? LocalDate.MAX : bEnd;
        return !aStart.isAfter(bMax) && !bStart.isAfter(aMax);
    }

    private LocalDate parseRequired(String value, String message) {
        if (value == null || value.isBlank()) {
            throw new RuntimeException(message);
        }
        return LocalDate.parse(value);
    }

    private LocalDate parseOptional(String value) {
        if (value == null || value.isBlank()) {
            return null;
        }
        return LocalDate.parse(value);
    }

    private CharacterDispatchPeriodDTO convertToDTO(CharacterDispatchPeriod period, Map<Long, String> idToName) {
        CharacterDispatchPeriodDTO dto = new CharacterDispatchPeriodDTO();
        dto.setId(period.getId());
        dto.setCharacterId(period.getCharacterId());
        dto.setCharacterName(idToName.get(period.getCharacterId()));
        dto.setStartDate(period.getStartDate().format(DATE_FMT));
        dto.setEndDate(period.getEndDate() == null ? null : period.getEndDate().format(DATE_FMT));
        return dto;
    }
}
