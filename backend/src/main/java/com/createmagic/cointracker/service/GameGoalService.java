package com.createmagic.cointracker.service;

import cn.dev33.satoken.stp.StpUtil;
import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.core.conditions.update.LambdaUpdateWrapper;
import com.createmagic.cointracker.dto.GameGoalDTO;
import com.createmagic.cointracker.entity.GameGoal;
import com.createmagic.cointracker.entity.UserInfo;
import com.createmagic.cointracker.mapper.CoinRecordMapper;
import com.createmagic.cointracker.mapper.GameGoalMapper;
import com.createmagic.cointracker.mapper.UserInfoMapper;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;

import java.math.BigDecimal;
import java.math.RoundingMode;
import java.time.format.DateTimeFormatter;
import java.util.List;

@Service
@RequiredArgsConstructor
public class GameGoalService {

    private final GameGoalMapper gameGoalMapper;
    private final UserInfoMapper userInfoMapper;
    private final CoinRecordMapper coinRecordMapper;

    public List<GameGoalDTO> listGoals() {
        Long userId = StpUtil.getLoginIdAsLong();
        UserInfo userInfo = userInfoMapper.selectById(userId);
        Long userTotalCoins = userInfo != null ? userInfo.getTotalBalance() : 0L;

        LambdaQueryWrapper<GameGoal> wrapper = new LambdaQueryWrapper<>();
        wrapper.eq(GameGoal::getUserId, userId)
                .eq(GameGoal::getDeleted, 0)
                .orderByDesc(GameGoal::getIsPinned)
                .orderByDesc(GameGoal::getCreatedAt);

        List<GameGoal> goals = gameGoalMapper.selectList(wrapper);
        return goals.stream().map(goal -> convertToDTO(goal, userTotalCoins)).toList();
    }

    public GameGoalDTO createGoal(GameGoalDTO dto) {
        Long userId = StpUtil.getLoginIdAsLong();

        if (dto.getIsPinned() != null && dto.getIsPinned() == 1) {
            unpinAll(userId);
        }

        UserInfo userInfo = userInfoMapper.selectById(userId);
        Long userTotalCoins = userInfo != null ? userInfo.getTotalBalance() : 0L;

        GameGoal goal = new GameGoal();
        goal.setUserId(userId);
        goal.setGoalType(dto.getGoalType());
        goal.setGoalName(dto.getGoalName());
        goal.setTargetItem(dto.getTargetItem());
        goal.setOpenedCount(dto.getOpenedCount() != null ? dto.getOpenedCount() : 0);
        goal.setPityCount(dto.getPityCount() != null ? dto.getPityCount() : 0);
        goal.setCostPerBox(dto.getCostPerBox() != null ? dto.getCostPerBox() : 0);
        goal.setTotalPityCoins(goal.getPityCount() * goal.getCostPerBox());
        goal.setIsLucky(dto.getIsLucky() != null ? dto.getIsLucky() : 0);
        goal.setTargetAmount(dto.getTargetAmount() != null ? dto.getTargetAmount() : 0);
        goal.setCurrentAmount(dto.getCurrentAmount() != null ? dto.getCurrentAmount() : 0);
        goal.setUnitPrice(dto.getUnitPrice() != null ? dto.getUnitPrice() : 0);
        goal.setIsPinned(dto.getIsPinned() != null ? dto.getIsPinned() : 0);
        goal.setStatus(dto.getStatus() != null ? dto.getStatus() : 0);

        if (goal.getGoalType() == 1) {
            goal.setCurrentCoins(dto.getIsPinned() != null && dto.getIsPinned() == 1
                    ? userTotalCoins.intValue()
                    : (dto.getCurrentCoins() != null ? dto.getCurrentCoins() : 0));
        }

        gameGoalMapper.insert(goal);
        return convertToDTO(goal, userTotalCoins);
    }

    public GameGoalDTO updateGoal(Long id, GameGoalDTO dto) {
        Long userId = StpUtil.getLoginIdAsLong();
        GameGoal goal = gameGoalMapper.selectById(id);
        if (goal == null || !goal.getUserId().equals(userId)) {
            return null;
        }

        if (dto.getIsPinned() != null && dto.getIsPinned() == 1 && !goal.getIsPinned().equals(1)) {
            unpinAll(userId);
        }

        if (dto.getGoalName() != null)
            goal.setGoalName(dto.getGoalName());
        if (dto.getTargetItem() != null)
            goal.setTargetItem(dto.getTargetItem());
        if (dto.getOpenedCount() != null)
            goal.setOpenedCount(dto.getOpenedCount());
        if (dto.getPityCount() != null)
            goal.setPityCount(dto.getPityCount());
        if (dto.getCostPerBox() != null)
            goal.setCostPerBox(dto.getCostPerBox());
        goal.setTotalPityCoins(goal.getPityCount() * goal.getCostPerBox());
        if (dto.getIsLucky() != null)
            goal.setIsLucky(dto.getIsLucky());
        if (dto.getTargetAmount() != null)
            goal.setTargetAmount(dto.getTargetAmount());
        if (dto.getCurrentAmount() != null)
            goal.setCurrentAmount(dto.getCurrentAmount());
        if (dto.getUnitPrice() != null)
            goal.setUnitPrice(dto.getUnitPrice());
        if (dto.getIsPinned() != null)
            goal.setIsPinned(dto.getIsPinned());
        if (dto.getStatus() != null)
            goal.setStatus(dto.getStatus());

        UserInfo userInfo = userInfoMapper.selectById(userId);
        Long userTotalCoins = userInfo != null ? userInfo.getTotalBalance() : 0L;

        if (goal.getGoalType() == 1 && goal.getIsPinned() == 1) {
            goal.setCurrentCoins(userTotalCoins.intValue());
        } else if (dto.getCurrentCoins() != null && goal.getIsPinned() != 1) {
            goal.setCurrentCoins(dto.getCurrentCoins());
        }

        gameGoalMapper.updateById(goal);
        return convertToDTO(goal, userTotalCoins);
    }

    public void deleteGoal(Long id) {
        Long userId = StpUtil.getLoginIdAsLong();
        GameGoal goal = gameGoalMapper.selectById(id);
        if (goal != null && goal.getUserId().equals(userId)) {
            gameGoalMapper.deleteById(id);
        }
    }

    private void unpinAll(Long userId) {
        LambdaUpdateWrapper<GameGoal> wrapper = new LambdaUpdateWrapper<>();
        wrapper.eq(GameGoal::getUserId, userId)
                .eq(GameGoal::getIsPinned, 1)
                .set(GameGoal::getIsPinned, 0);
        gameGoalMapper.update(null, wrapper);
    }

    private GameGoalDTO convertToDTO(GameGoal goal, Long userTotalCoins) {
        GameGoalDTO dto = new GameGoalDTO();
        dto.setId(goal.getId());
        dto.setGoalType(goal.getGoalType());
        dto.setGoalName(goal.getGoalName());
        dto.setTargetItem(goal.getTargetItem());
        dto.setOpenedCount(goal.getOpenedCount());
        dto.setPityCount(goal.getPityCount());
        dto.setCostPerBox(goal.getCostPerBox());
        dto.setTotalPityCoins(goal.getTotalPityCoins());
        dto.setCurrentCoins(goal.getCurrentCoins());
        dto.setIsLucky(goal.getIsLucky());
        dto.setTargetAmount(goal.getTargetAmount());
        dto.setCurrentAmount(goal.getCurrentAmount());
        dto.setUnitPrice(goal.getUnitPrice());
        dto.setIsPinned(goal.getIsPinned());
        dto.setStatus(goal.getStatus());
        dto.setCreatedAt(goal.getCreatedAt().format(DateTimeFormatter.ofPattern("yyyy-MM-dd HH:mm:ss")));
        dto.setUpdatedAt(goal.getUpdatedAt().format(DateTimeFormatter.ofPattern("yyyy-MM-dd HH:mm:ss")));
        dto.setUserTotalCoins(userTotalCoins);

        if (goal.getGoalType() == 1) {
            int effectiveCoins = goal.getIsPinned() == 1 ? userTotalCoins.intValue() : goal.getCurrentCoins();
            int convertibleCount = (goal.getCostPerBox() != null && goal.getCostPerBox() > 0)
                    ? effectiveCoins / goal.getCostPerBox()
                    : 0;
            dto.setConvertibleCount(convertibleCount);
            if (goal.getPityCount() != null && goal.getPityCount() > 0) {
                double progress = Math.min(100.0,
                        (double) (goal.getOpenedCount() + convertibleCount) / goal.getPityCount() * 100);
                dto.setProgress(BigDecimal.valueOf(progress).setScale(1, RoundingMode.HALF_UP).doubleValue());
            } else {
                dto.setProgress(0.0);
            }
            dto.setTotalNeededCoins(goal.getTotalPityCoins() != null ? goal.getTotalPityCoins() : 0);
        } else {
            int effectiveCoins = goal.getIsPinned() == 1 ? userTotalCoins.intValue() : 0;
            int convertibleCount = (goal.getUnitPrice() != null && goal.getUnitPrice() > 0)
                    ? effectiveCoins / goal.getUnitPrice()
                    : 0;
            dto.setConvertibleCount(convertibleCount);
            if (goal.getTargetAmount() != null && goal.getTargetAmount() > 0) {
                double progress = Math.min(100.0,
                        (double) (goal.getCurrentAmount() + convertibleCount) / goal.getTargetAmount() * 100);
                dto.setProgress(BigDecimal.valueOf(progress).setScale(1, RoundingMode.HALF_UP).doubleValue());
            } else {
                dto.setProgress(0.0);
            }
            dto.setTotalNeededCoins(goal.getUnitPrice() != null && goal.getTargetAmount() != null
                    ? goal.getUnitPrice() * goal.getTargetAmount()
                    : 0);
        }

        return dto;
    }
}
