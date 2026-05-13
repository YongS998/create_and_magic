package com.createmagic.cointracker.service;

import cn.dev33.satoken.stp.StpUtil;
import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.createmagic.cointracker.dto.FishingRobotPositionDTO;
import com.createmagic.cointracker.entity.FishingRobotPosition;
import com.createmagic.cointracker.mapper.FishingRobotPositionMapper;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;

import java.time.format.DateTimeFormatter;
import java.util.List;

@Service
@RequiredArgsConstructor
public class FishingRobotPositionService {

    private final FishingRobotPositionMapper positionMapper;

    private static final DateTimeFormatter DATE_FORMATTER = DateTimeFormatter.ofPattern("yyyy-MM-dd HH:mm:ss");

    public List<FishingRobotPositionDTO> listAll() {
        LambdaQueryWrapper<FishingRobotPosition> wrapper = new LambdaQueryWrapper<>();
        wrapper.eq(FishingRobotPosition::getDeleted, 0)
                .orderByAsc(FishingRobotPosition::getSortOrder)
                .orderByAsc(FishingRobotPosition::getCreatedAt);
        return positionMapper.selectList(wrapper).stream()
                .map(this::convertToDTO)
                .toList();
    }

    public FishingRobotPositionDTO create(FishingRobotPositionDTO dto) {
        FishingRobotPosition position = new FishingRobotPosition();
        position.setName(dto.getName());
        position.setSortOrder(dto.getSortOrder() != null ? dto.getSortOrder() : 0);
        positionMapper.insert(position);
        return convertToDTO(position);
    }

    public FishingRobotPositionDTO update(FishingRobotPositionDTO dto) {
        Long userId = StpUtil.getLoginIdAsLong();
        FishingRobotPosition position = positionMapper.selectById(dto.getId());
        if (position == null) {
            throw new RuntimeException("位置不存在");
        }
        if (dto.getName() != null) {
            position.setName(dto.getName());
        }
        if (dto.getSortOrder() != null) {
            position.setSortOrder(dto.getSortOrder());
        }
        positionMapper.updateById(position);
        return convertToDTO(position);
    }

    public void delete(Long id) {
        FishingRobotPosition position = positionMapper.selectById(id);
        if (position != null) {
            positionMapper.deleteById(id);
        }
    }

    private FishingRobotPositionDTO convertToDTO(FishingRobotPosition position) {
        FishingRobotPositionDTO dto = new FishingRobotPositionDTO();
        dto.setId(position.getId());
        dto.setName(position.getName());
        dto.setSortOrder(position.getSortOrder());
        dto.setCreatedAt(position.getCreatedAt().format(DATE_FORMATTER));
        return dto;
    }
}
