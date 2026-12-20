package com.createmagic.cointracker.service;

import cn.dev33.satoken.stp.StpUtil;
import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.createmagic.cointracker.dto.LegendaryQuestDTO;
import com.createmagic.cointracker.entity.CharacterDispatchPeriod;
import com.createmagic.cointracker.entity.GameCharacter;
import com.createmagic.cointracker.entity.LegendaryQuest;
import com.createmagic.cointracker.mapper.CharacterDispatchPeriodMapper;
import com.createmagic.cointracker.mapper.GameCharacterMapper;
import com.createmagic.cointracker.mapper.LegendaryQuestMapper;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;

import com.createmagic.cointracker.dto.GameCharacterDTO;
import com.createmagic.cointracker.entity.GameCharacter;

import java.time.LocalDate;
import java.time.YearMonth;
import java.time.format.DateTimeFormatter;
import java.time.temporal.ChronoUnit;
import java.util.ArrayList;
import java.util.HashSet;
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
    private final CharacterDispatchPeriodMapper dispatchPeriodMapper;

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

    /**
     * 月度传说统计：只统计"派遣中角色"的产出。
     * 传说概率 = 传说数 ÷ 角色天（派遣角色数 × 天数）；判定 = 与其余月份平均概率的偏离是否在 ±30% 以内。
     */
    public Map<String, Object> getMonthlyStats() {
        Long userId = StpUtil.getLoginIdAsLong();
        List<LegendaryQuest> quests = legendaryQuestMapper.selectList(new LambdaQueryWrapper<LegendaryQuest>()
                .eq(LegendaryQuest::getUserId, userId)
                .eq(LegendaryQuest::getDeleted, 0)
                .orderByAsc(LegendaryQuest::getDate));
        List<CharacterDispatchPeriod> periods = dispatchPeriodMapper.selectList(
                new LambdaQueryWrapper<CharacterDispatchPeriod>()
                        .eq(CharacterDispatchPeriod::getUserId, userId)
                        .eq(CharacterDispatchPeriod::getDeleted, 0));

        LocalDate today = LocalDate.now();
        YearMonth currentMonth = YearMonth.from(today);

        YearMonth firstMonth = null;
        for (CharacterDispatchPeriod p : periods) {
            YearMonth m = YearMonth.from(p.getStartDate());
            if (firstMonth == null || m.isBefore(firstMonth)) firstMonth = m;
        }
        for (LegendaryQuest q : quests) {
            YearMonth m = YearMonth.from(q.getDate());
            if (firstMonth == null || m.isBefore(firstMonth)) firstMonth = m;
        }

        List<MonthBucket> buckets = new ArrayList<>();
        if (firstMonth != null && !firstMonth.isAfter(currentMonth)) {
            for (YearMonth m = firstMonth; !m.isAfter(currentMonth); m = m.plusMonths(1)) {
                buckets.add(buildMonthBucket(m, currentMonth, today, quests, periods));
            }
        }

        // 基线：只用已结束的月份，逐月判定时把自己剔除，避免自己拉平均自己
        long poolCharDays = 0;
        int poolCounted = 0;
        for (MonthBucket b : buckets) {
            if (!b.inProgress) {
                poolCharDays += b.charDays;
                poolCounted += b.counted;
            }
        }

        List<Map<String, Object>> months = new ArrayList<>();
        List<String> anomalies = new ArrayList<>();
        int totalCounted = 0;
        int totalRaw = 0;
        int excludedTotal = 0;
        long totalCharDays = 0;

        for (MonthBucket b : buckets) {
            long baseDays = poolCharDays - (b.inProgress ? 0 : b.charDays);
            int baseCounted = poolCounted - (b.inProgress ? 0 : b.counted);
            double baseline = baseDays > 0 ? (double) baseCounted / baseDays : 0.0;

            Double diffPercent = null;
            double threshold = b.counted > 0 ? Math.max(30.0, 200.0 / Math.sqrt(b.counted)) : 100.0;
            String verdict;
            if (b.days < 7 || b.charDays == 0 || baseline <= 0) {
                verdict = "数据不足";
            } else {
                diffPercent = (b.rate() / baseline - 1) * 100;
                if (Math.abs(diffPercent) <= threshold) {
                    verdict = "正常";
                } else {
                    verdict = diffPercent < 0 ? "偏低" : "偏高";
                }
            }

            String note = buildNote(b, verdict, diffPercent, threshold);

            Map<String, Object> row = new LinkedHashMap<>();
            row.put("month", b.month.toString());
            row.put("inProgress", b.inProgress);
            row.put("questCount", b.counted);
            row.put("excludedCount", b.excluded);
            row.put("rawCount", b.counted + b.excluded);
            row.put("characterDays", b.charDays);
            row.put("characterCount", b.characterCount);
            row.put("avgCharacterCount", b.days > 0 ? round((double) b.charDays / b.days, 1) : 0.0);
            row.put("days", b.days);
            row.put("probability", b.charDays > 0 ? round(b.rate() * 100, 2) : null);
            row.put("perDay", b.days > 0 ? round((double) b.counted / b.days, 2) : null);
            row.put("diffPercent", diffPercent == null ? null : round(diffPercent, 1));
            row.put("threshold", round(threshold, 0));
            row.put("verdict", verdict);
            row.put("blankDays", b.blankDays);
            row.put("maxDrought", b.maxDrought);
            row.put("note", note);
            months.add(row);

            totalCounted += b.counted;
            totalRaw += b.counted + b.excluded;
            excludedTotal += b.excluded;
            totalCharDays += b.charDays;
            if (!b.inProgress && ("偏低".equals(verdict) || "偏高".equals(verdict))) {
                anomalies.add(b.month + " " + verdict);
            }
        }

        Map<String, Object> summary = new LinkedHashMap<>();
        summary.put("startMonth", firstMonth == null ? null : firstMonth.toString());
        summary.put("currentMonth", currentMonth.toString());
        summary.put("hasPeriods", !periods.isEmpty());
        summary.put("baselineRate", poolCharDays > 0 ? round((double) poolCounted / poolCharDays * 100, 2) : null);
        summary.put("totalQuests", totalCounted);
        summary.put("totalRawQuests", totalRaw);
        summary.put("excludedTotal", excludedTotal);
        summary.put("totalCharacterDays", totalCharDays);
        summary.put("rule", "与其余月份平均概率偏离 ±30% 以内视为正常，超出才提示偏低或偏高；当月未结束会照常给出结果并标注进行中");
        summary.put("anomalies", anomalies);

        Map<String, Object> result = new LinkedHashMap<>();
        result.put("summary", summary);
        result.put("months", months);
        return result;
    }

    private MonthBucket buildMonthBucket(YearMonth month, YearMonth currentMonth, LocalDate today,
                                         List<LegendaryQuest> quests, List<CharacterDispatchPeriod> periods) {
        MonthBucket bucket = new MonthBucket();
        bucket.month = month;
        bucket.inProgress = month.equals(currentMonth);

        LocalDate monthStart = month.atDay(1);
        LocalDate effectiveEnd = bucket.inProgress ? today : month.atEndOfMonth();
        if (effectiveEnd.isAfter(today)) {
            effectiveEnd = today;
        }
        bucket.days = (int) ChronoUnit.DAYS.between(monthStart, effectiveEnd) + 1;

        Set<Long> characters = new HashSet<>();
        for (CharacterDispatchPeriod p : periods) {
            LocalDate periodStart = p.getStartDate();
            LocalDate periodEnd = p.getEndDate() == null ? today : p.getEndDate();
            if (periodEnd.isAfter(today)) {
                periodEnd = today;
            }
            LocalDate from = periodStart.isAfter(monthStart) ? periodStart : monthStart;
            LocalDate to = periodEnd.isBefore(effectiveEnd) ? periodEnd : effectiveEnd;
            if (from.isAfter(to)) {
                continue;
            }
            bucket.charDays += ChronoUnit.DAYS.between(from, to) + 1;
            characters.add(p.getCharacterId());
        }
        bucket.characterCount = characters.size();

        Set<LocalDate> datesWithQuest = new HashSet<>();
        for (LegendaryQuest q : quests) {
            LocalDate d = q.getDate();
            if (d.isBefore(monthStart) || d.isAfter(effectiveEnd)) {
                continue;
            }
            datesWithQuest.add(d);
            boolean covered = periods.stream().anyMatch(p -> p.getCharacterId().equals(q.getCharacterId())
                    && covers(p, d, today));
            if (covered) {
                bucket.counted++;
            } else {
                bucket.excluded++;
            }
        }

        int run = 0;
        for (LocalDate d = monthStart; !d.isAfter(effectiveEnd); d = d.plusDays(1)) {
            if (datesWithQuest.contains(d)) {
                run = 0;
            } else {
                bucket.blankDays++;
                run++;
                if (run > bucket.maxDrought) {
                    bucket.maxDrought = run;
                }
            }
        }
        return bucket;
    }

    private boolean covers(CharacterDispatchPeriod period, LocalDate date, LocalDate today) {
        LocalDate end = period.getEndDate() == null ? today : period.getEndDate();
        return !date.isBefore(period.getStartDate()) && !date.isAfter(end);
    }

    private String buildNote(MonthBucket b, String verdict, Double diffPercent, double threshold) {
        if (b.charDays == 0) {
            return "这段期间没有填任何派遣期，无法计算（去「角色管理」填派遣期）";
        }
        if (diffPercent == null) {
            return "数据不足，暂不判定";
        }
        StringBuilder sb = new StringBuilder();
        if (b.inProgress) {
            sb.append("进行中，已过 ").append(b.days).append(" 天；");
        }
        sb.append(String.format("比平均%s %.0f%%", diffPercent < 0 ? "低" : "高", Math.abs(diffPercent)));
        if ("正常".equals(verdict)) {
            sb.append(String.format("，在正常范围（±%.0f%%）内", threshold));
        } else {
            sb.append(String.format("，超出正常范围（±%.0f%%）", threshold));
        }
        if (b.excluded > 0) {
            sb.append("；另有 ").append(b.excluded).append(" 条来自未填派遣期的角色，未计入");
        }
        return sb.toString();
    }

    private static double round(double value, int digits) {
        double factor = Math.pow(10, digits);
        return Math.round(value * factor) / factor;
    }

    private static final class MonthBucket {
        private YearMonth month;
        private int days;
        private long charDays;
        private int characterCount;
        private int counted;
        private int excluded;
        private int blankDays;
        private int maxDrought;
        private boolean inProgress;

        private double rate() {
            return charDays > 0 ? (double) counted / charDays : 0.0;
        }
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
