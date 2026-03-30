package com.createmagic.cointracker.service;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.createmagic.cointracker.dto.FurnaceCategoryDTO;
import com.createmagic.cointracker.entity.FurnaceCategory;
import com.createmagic.cointracker.mapper.FurnaceCategoryMapper;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;

import java.time.format.DateTimeFormatter;
import java.util.List;

@Service
@RequiredArgsConstructor
public class FurnaceCategoryService {

    private final FurnaceCategoryMapper furnaceCategoryMapper;

    public List<FurnaceCategoryDTO> listAll() {
        LambdaQueryWrapper<FurnaceCategory> wrapper = new LambdaQueryWrapper<>();
        wrapper.eq(FurnaceCategory::getDeleted, 0)
                .orderByAsc(FurnaceCategory::getSortOrder)
                .orderByAsc(FurnaceCategory::getCreatedAt);
        List<FurnaceCategory> list = furnaceCategoryMapper.selectList(wrapper);
        return list.stream().map(this::convertToDTO).toList();
    }

    public FurnaceCategoryDTO create(FurnaceCategoryDTO dto) {
        FurnaceCategory category = new FurnaceCategory();
        category.setName(dto.getName());
        category.setSortOrder(dto.getSortOrder() != null ? dto.getSortOrder() : 0);
        furnaceCategoryMapper.insert(category);
        return convertToDTO(category);
    }

    public FurnaceCategoryDTO update(FurnaceCategoryDTO dto) {
        FurnaceCategory category = furnaceCategoryMapper.selectById(dto.getId());
        if (category == null) {
            throw new RuntimeException("分类不存在");
        }
        if (dto.getName() != null) {
            category.setName(dto.getName());
        }
        if (dto.getSortOrder() != null) {
            category.setSortOrder(dto.getSortOrder());
        }
        furnaceCategoryMapper.updateById(category);
        return convertToDTO(category);
    }

    public void delete(Long id) {
        furnaceCategoryMapper.deleteById(id);
    }

    private FurnaceCategoryDTO convertToDTO(FurnaceCategory category) {
        FurnaceCategoryDTO dto = new FurnaceCategoryDTO();
        dto.setId(category.getId());
        dto.setName(category.getName());
        dto.setSortOrder(category.getSortOrder());
        if (category.getCreatedAt() != null) {
            dto.setCreatedAt(category.getCreatedAt().format(DateTimeFormatter.ofPattern("yyyy-MM-dd HH:mm:ss")));
        }
        return dto;
    }
}
