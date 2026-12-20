package com.createmagic.cointracker.service;

import cn.dev33.satoken.stp.StpUtil;
import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.createmagic.cointracker.dto.MistakeCategoryDTO;
import com.createmagic.cointracker.entity.MistakeCategory;
import com.createmagic.cointracker.mapper.MistakeCategoryMapper;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;

import java.time.format.DateTimeFormatter;
import java.util.List;

@Service
@RequiredArgsConstructor
public class MistakeCategoryService {

    private final MistakeCategoryMapper mistakeCategoryMapper;

    public List<MistakeCategoryDTO> listAll() {
        Long userId = StpUtil.getLoginIdAsLong();
        LambdaQueryWrapper<MistakeCategory> wrapper = new LambdaQueryWrapper<>();
        wrapper.eq(MistakeCategory::getUserId, userId)
                .eq(MistakeCategory::getDeleted, 0)
                .orderByAsc(MistakeCategory::getSortOrder)
                .orderByAsc(MistakeCategory::getCreatedAt);
        List<MistakeCategory> list = mistakeCategoryMapper.selectList(wrapper);
        return list.stream().map(this::convertToDTO).toList();
    }

    public MistakeCategoryDTO create(MistakeCategoryDTO dto) {
        Long userId = StpUtil.getLoginIdAsLong();
        MistakeCategory category = new MistakeCategory();
        category.setUserId(userId);
        category.setName(dto.getName());
        category.setColor(dto.getColor() != null ? dto.getColor() : "#909399");
        category.setSortOrder(dto.getSortOrder() != null ? dto.getSortOrder() : 0);
        mistakeCategoryMapper.insert(category);
        return convertToDTO(category);
    }

    public MistakeCategoryDTO update(MistakeCategoryDTO dto) {
        Long userId = StpUtil.getLoginIdAsLong();
        MistakeCategory category = mistakeCategoryMapper.selectById(dto.getId());
        if (category == null || !category.getUserId().equals(userId)) {
            throw new RuntimeException("分类不存在");
        }
        if (dto.getName() != null) {
            category.setName(dto.getName());
        }
        if (dto.getColor() != null) {
            category.setColor(dto.getColor());
        }
        if (dto.getSortOrder() != null) {
            category.setSortOrder(dto.getSortOrder());
        }
        mistakeCategoryMapper.updateById(category);
        return convertToDTO(category);
    }

    public void delete(Long id) {
        Long userId = StpUtil.getLoginIdAsLong();
        MistakeCategory category = mistakeCategoryMapper.selectById(id);
        if (category != null && category.getUserId().equals(userId)) {
            mistakeCategoryMapper.deleteById(id);
        }
    }

    private MistakeCategoryDTO convertToDTO(MistakeCategory category) {
        MistakeCategoryDTO dto = new MistakeCategoryDTO();
        dto.setId(category.getId());
        dto.setName(category.getName());
        dto.setColor(category.getColor());
        dto.setSortOrder(category.getSortOrder());
        if (category.getCreatedAt() != null) {
            dto.setCreatedAt(category.getCreatedAt().format(DateTimeFormatter.ofPattern("yyyy-MM-dd HH:mm:ss")));
        }
        return dto;
    }
}
