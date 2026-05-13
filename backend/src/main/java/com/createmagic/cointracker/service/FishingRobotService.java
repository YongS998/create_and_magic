package com.createmagic.cointracker.service;

import cn.dev33.satoken.stp.StpUtil;
import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.createmagic.cointracker.dto.FishingRobotRecordDTO;
import com.createmagic.cointracker.entity.BaitBallRecipe;
import com.createmagic.cointracker.entity.FishingRobotPosition;
import com.createmagic.cointracker.entity.FishingRobotRecord;
import com.createmagic.cointracker.entity.GameCharacter;
import com.createmagic.cointracker.mapper.BaitBallRecipeMapper;
import com.createmagic.cointracker.mapper.FishingRobotPositionMapper;
import com.createmagic.cointracker.mapper.FishingRobotRecordMapper;
import com.createmagic.cointracker.mapper.GameCharacterMapper;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;

import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;
import java.util.List;

@Service
@RequiredArgsConstructor
public class FishingRobotService {

    private final FishingRobotRecordMapper recordMapper;
    private final GameCharacterMapper characterMapper;
    private final FishingRobotPositionMapper positionMapper;
    private final BaitBallRecipeMapper recipeMapper;

    private static final DateTimeFormatter DATE_FORMATTER = DateTimeFormatter.ofPattern("yyyy-MM-dd HH:mm:ss");

    public List<FishingRobotRecordDTO> listByUser() {
        Long userId = StpUtil.getLoginIdAsLong();
        LambdaQueryWrapper<FishingRobotRecord> wrapper = new LambdaQueryWrapper<>();
        wrapper.eq(FishingRobotRecord::getUserId, userId)
                .eq(FishingRobotRecord::getDeleted, 0)
                .orderByDesc(FishingRobotRecord::getStartTime);
        return recordMapper.selectList(wrapper).stream()
                .map(this::convertToDTO)
                .toList();
    }

    public FishingRobotRecordDTO create(FishingRobotRecordDTO dto) {
        Long userId = StpUtil.getLoginIdAsLong();

        // 验证角色
        GameCharacter character = characterMapper.selectById(dto.getCharacterId());
        if (character == null || !character.getUserId().equals(userId)) {
            throw new RuntimeException("角色不存在或无权使用");
        }

        // 验证位置
        FishingRobotPosition position = positionMapper.selectById(dto.getPositionId());
        if (position == null) {
            throw new RuntimeException("钓鱼位置不存在");
        }

        // 验证配方
        BaitBallRecipe recipe = recipeMapper.selectById(dto.getRecipeId());
        if (recipe == null) {
            throw new RuntimeException("诱饵球配方不存在");
        }

        // 验证数量
        int count = dto.getBaitBallCount();
        if (count < 1 || count > 6) {
            throw new RuntimeException("诱饵球数量必须在1-6之间");
        }

        FishingRobotRecord record = new FishingRobotRecord();
        record.setUserId(userId);
        record.setCharacterId(dto.getCharacterId());
        record.setPositionId(dto.getPositionId());
        record.setRecipeId(dto.getRecipeId());
        record.setBaitBallCount(count);
        // 使用当前时刻作为开始时间
        record.setStartTime(LocalDateTime.now());
        recordMapper.insert(record);

        return convertToDTO(record);
    }

    public void delete(Long id) {
        Long userId = StpUtil.getLoginIdAsLong();
        FishingRobotRecord record = recordMapper.selectById(id);
        if (record != null && record.getUserId().equals(userId)) {
            recordMapper.deleteById(id);
        }
    }

    private FishingRobotRecordDTO convertToDTO(FishingRobotRecord record) {
        FishingRobotRecordDTO dto = new FishingRobotRecordDTO();
        dto.setId(record.getId());
        dto.setUserId(record.getUserId());
        dto.setCharacterId(record.getCharacterId());
        dto.setPositionId(record.getPositionId());
        dto.setRecipeId(record.getRecipeId());
        dto.setBaitBallCount(record.getBaitBallCount());

        // 获取角色名
        GameCharacter character = characterMapper.selectById(record.getCharacterId());
        if (character != null) {
            dto.setCharacterName(character.getName());
        }

        // 获取位置名
        FishingRobotPosition position = positionMapper.selectById(record.getPositionId());
        if (position != null) {
            dto.setPositionName(position.getName());
        }

        // 获取配方名
        BaitBallRecipe recipe = recipeMapper.selectById(record.getRecipeId());
        if (recipe != null) {
            dto.setRecipeName(recipe.getName());
        }

        // 计算完成时间
        LocalDateTime startTime = record.getStartTime();
        LocalDateTime finishTime = startTime.plusHours(record.getBaitBallCount() * 4L);
        dto.setStartTime(startTime.format(DATE_FORMATTER));
        dto.setEstimatedFinishTime(finishTime.format(DATE_FORMATTER));

        dto.setCreatedAt(record.getCreatedAt().format(DATE_FORMATTER));

        return dto;
    }
}
