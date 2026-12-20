package com.createmagic.cointracker.service;

import cn.dev33.satoken.stp.StpUtil;
import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.createmagic.cointracker.dto.CombatMistakeDTO;
import com.createmagic.cointracker.entity.CombatMistake;
import com.createmagic.cointracker.entity.MistakeCategory;
import com.createmagic.cointracker.mapper.CombatMistakeMapper;
import com.createmagic.cointracker.mapper.MistakeCategoryMapper;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;

import java.time.LocalDate;
import java.time.format.DateTimeFormatter;
import java.util.*;
import java.util.stream.Collectors;

@Service
@RequiredArgsConstructor
public class CombatMistakeService {

    private final CombatMistakeMapper combatMistakeMapper;
    private final MistakeCategoryMapper mistakeCategoryMapper;

    public List<CombatMistakeDTO> listAll(Long categoryId, Integer status, String startDate, String endDate) {
        Long userId = StpUtil.getLoginIdAsLong();
        LambdaQueryWrapper<CombatMistake> wrapper = new LambdaQueryWrapper<>();
        wrapper.eq(CombatMistake::getUserId, userId)
                .eq(CombatMistake::getDeleted, 0);
        if (categoryId != null) {
            wrapper.eq(CombatMistake::getCategoryId, categoryId);
        }
        if (status != null) {
            wrapper.eq(CombatMistake::getStatus, status);
        }
        if (startDate != null && !startDate.isEmpty()) {
            wrapper.ge(CombatMistake::getBattleDate, LocalDate.parse(startDate));
        }
        if (endDate != null && !endDate.isEmpty()) {
            wrapper.le(CombatMistake::getBattleDate, LocalDate.parse(endDate));
        }
        wrapper.orderByDesc(CombatMistake::getBattleDate)
                .orderByDesc(CombatMistake::getCreatedAt);
        List<CombatMistake> records = combatMistakeMapper.selectList(wrapper);
        return records.stream().map(this::convertToDTO).toList();
    }

    public CombatMistakeDTO getDetail(Long id) {
        CombatMistake record = combatMistakeMapper.selectById(id);
        if (record == null) {
            return null;
        }
        return convertToDTO(record);
    }

    public CombatMistakeDTO create(CombatMistakeDTO dto) {
        Long userId = StpUtil.getLoginIdAsLong();
        CombatMistake record = new CombatMistake();
        record.setUserId(userId);
        record.setCategoryId(dto.getCategoryId());
        record.setBattleDate(LocalDate.parse(dto.getBattleDate()));
        record.setOpponent(dto.getOpponent());
        record.setOutcome(dto.getOutcome() != null ? dto.getOutcome() : 0);
        record.setMistakeDescription(dto.getMistakeDescription());
        record.setRootCause(dto.getRootCause());
        record.setImprovementPlan(dto.getImprovementPlan());
        record.setStatus(dto.getStatus() != null ? dto.getStatus() : 0);
        record.setLessonLearned(dto.getLessonLearned());
        combatMistakeMapper.insert(record);
        return convertToDTO(record);
    }

    public CombatMistakeDTO update(Long id, CombatMistakeDTO dto) {
        Long userId = StpUtil.getLoginIdAsLong();
        CombatMistake record = combatMistakeMapper.selectById(id);
        if (record == null || !record.getUserId().equals(userId)) {
            throw new RuntimeException("记录不存在");
        }
        if (dto.getCategoryId() != null) {
            record.setCategoryId(dto.getCategoryId());
        }
        if (dto.getBattleDate() != null) {
            record.setBattleDate(LocalDate.parse(dto.getBattleDate()));
        }
        if (dto.getOpponent() != null) {
            record.setOpponent(dto.getOpponent());
        }
        if (dto.getOutcome() != null) {
            record.setOutcome(dto.getOutcome());
        }
        if (dto.getMistakeDescription() != null) {
            record.setMistakeDescription(dto.getMistakeDescription());
        }
        if (dto.getRootCause() != null) {
            record.setRootCause(dto.getRootCause());
        }
        if (dto.getImprovementPlan() != null) {
            record.setImprovementPlan(dto.getImprovementPlan());
        }
        if (dto.getStatus() != null) {
            record.setStatus(dto.getStatus());
        }
        if (dto.getLessonLearned() != null) {
            record.setLessonLearned(dto.getLessonLearned());
        }
        combatMistakeMapper.updateById(record);
        return convertToDTO(record);
    }

    public void delete(Long id) {
        Long userId = StpUtil.getLoginIdAsLong();
        CombatMistake record = combatMistakeMapper.selectById(id);
        if (record != null && record.getUserId().equals(userId)) {
            combatMistakeMapper.deleteById(id);
        }
    }

    public Map<String, Object> getStats() {
        Long userId = StpUtil.getLoginIdAsLong();
        LambdaQueryWrapper<CombatMistake> wrapper = new LambdaQueryWrapper<>();
        wrapper.eq(CombatMistake::getUserId, userId)
                .eq(CombatMistake::getDeleted, 0);
        List<CombatMistake> allRecords = combatMistakeMapper.selectList(wrapper);

        int total = allRecords.size();
        long pending = allRecords.stream().filter(r -> r.getStatus() == 0).count();
        long improved = allRecords.stream().filter(r -> r.getStatus() == 1).count();
        long verified = allRecords.stream().filter(r -> r.getStatus() == 2).count();
        double rate = total > 0 ? (double) verified / total * 100 : 0;

        // Category distribution
        List<MistakeCategory> categories = mistakeCategoryMapper.selectList(
                new LambdaQueryWrapper<MistakeCategory>()
                        .eq(MistakeCategory::getUserId, userId)
                        .eq(MistakeCategory::getDeleted, 0));
        Map<Long, String> catIdToName = categories.stream()
                .collect(Collectors.toMap(MistakeCategory::getId, MistakeCategory::getName));
        Map<Long, String> catIdToColor = categories.stream()
                .collect(Collectors.toMap(MistakeCategory::getId, MistakeCategory::getColor));

        Map<Long, Long> categoryCount = allRecords.stream()
                .collect(Collectors.groupingBy(CombatMistake::getCategoryId, Collectors.counting()));

        List<Map<String, Object>> categoryDistribution = categoryCount.entrySet().stream()
                .sorted((a, b) -> b.getValue().compareTo(a.getValue()))
                .map(entry -> {
                    Map<String, Object> map = new LinkedHashMap<>();
                    map.put("categoryId", entry.getKey());
                    map.put("categoryName", catIdToName.getOrDefault(entry.getKey(), "未分类"));
                    map.put("color", catIdToColor.getOrDefault(entry.getKey(), "#909399"));
                    map.put("count", entry.getValue());
                    return map;
                })
                .toList();

        Map<String, Object> stats = new LinkedHashMap<>();
        stats.put("totalCount", total);
        stats.put("pendingCount", pending);
        stats.put("improvedCount", improved);
        stats.put("verifiedCount", verified);
        stats.put("improvementRate", Math.round(rate * 10.0) / 10.0);
        stats.put("categoryDistribution", categoryDistribution);
        return stats;
    }

    private CombatMistakeDTO convertToDTO(CombatMistake record) {
        CombatMistakeDTO dto = new CombatMistakeDTO();
        dto.setId(record.getId());
        dto.setCategoryId(record.getCategoryId());
        dto.setBattleDate(record.getBattleDate().format(DateTimeFormatter.ISO_LOCAL_DATE));
        dto.setOpponent(record.getOpponent());
        dto.setOutcome(record.getOutcome());
        dto.setMistakeDescription(record.getMistakeDescription());
        dto.setRootCause(record.getRootCause());
        dto.setImprovementPlan(record.getImprovementPlan());
        dto.setStatus(record.getStatus());
        dto.setLessonLearned(record.getLessonLearned());
        if (record.getCreatedAt() != null) {
            dto.setCreatedAt(record.getCreatedAt().format(DateTimeFormatter.ofPattern("yyyy-MM-dd HH:mm:ss")));
        }
        if (record.getUpdatedAt() != null) {
            dto.setUpdatedAt(record.getUpdatedAt().format(DateTimeFormatter.ofPattern("yyyy-MM-dd HH:mm:ss")));
        }
        // resolve category info
        MistakeCategory category = mistakeCategoryMapper.selectById(record.getCategoryId());
        if (category != null) {
            dto.setCategoryName(category.getName());
            dto.setCategoryColor(category.getColor());
        }
        return dto;
    }
}
