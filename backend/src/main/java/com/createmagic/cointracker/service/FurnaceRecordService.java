package com.createmagic.cointracker.service;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.createmagic.cointracker.dto.FurnaceRecordDTO;
import com.createmagic.cointracker.entity.FurnaceCategory;
import com.createmagic.cointracker.entity.FurnaceRecord;
import com.createmagic.cointracker.mapper.FurnaceCategoryMapper;
import com.createmagic.cointracker.mapper.FurnaceRecordMapper;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;

import java.time.format.DateTimeFormatter;
import java.util.List;
import java.util.Map;
import java.util.stream.Collectors;

@Service
@RequiredArgsConstructor
public class FurnaceRecordService {

    private final FurnaceRecordMapper furnaceRecordMapper;
    private final FurnaceCategoryMapper furnaceCategoryMapper;

    public List<FurnaceRecordDTO> listByCategory(Long categoryId) {
        LambdaQueryWrapper<FurnaceRecord> wrapper = new LambdaQueryWrapper<>();
        wrapper.eq(FurnaceRecord::getDeleted, 0);
        if (categoryId != null) {
            wrapper.eq(FurnaceRecord::getCategoryId, categoryId);
        }
        wrapper.orderByAsc(FurnaceRecord::getCreatedAt);
        List<FurnaceRecord> list = furnaceRecordMapper.selectList(wrapper);
        Map<Long, String> categoryNameMap = getCategoryNameMap();
        return list.stream().map(r -> convertToDTO(r, categoryNameMap)).toList();
    }

    public List<Map<String, Object>> listGroupedByCategory() {
        List<FurnaceCategory> categories = furnaceCategoryMapper.selectList(
                new LambdaQueryWrapper<FurnaceCategory>()
                        .eq(FurnaceCategory::getDeleted, 0)
                        .orderByAsc(FurnaceCategory::getSortOrder)
        );

        LambdaQueryWrapper<FurnaceRecord> recordWrapper = new LambdaQueryWrapper<>();
        recordWrapper.eq(FurnaceRecord::getDeleted, 0)
                .orderByAsc(FurnaceRecord::getCreatedAt);
        List<FurnaceRecord> allRecords = furnaceRecordMapper.selectList(recordWrapper);

        Map<Long, List<FurnaceRecordDTO>> grouped = allRecords.stream()
                .map(r -> convertToDTO(r, Map.of()))
                .collect(Collectors.groupingBy(FurnaceRecordDTO::getCategoryId));

        return categories.stream().map(cat -> {
            Map<String, Object> group = new java.util.LinkedHashMap<>();
            group.put("categoryId", cat.getId());
            group.put("categoryName", cat.getName());
            group.put("records", grouped.getOrDefault(cat.getId(), List.of()));
            return group;
        }).toList();
    }

    public FurnaceRecordDTO create(FurnaceRecordDTO dto) {
        FurnaceRecord record = new FurnaceRecord();
        record.setCategoryId(dto.getCategoryId());
        record.setSmeltMaterial(dto.getSmeltMaterial());
        record.setFuelName(dto.getFuelName());
        record.setFuelCount(dto.getFuelCount() != null ? dto.getFuelCount() : 0);
        record.setRemark(dto.getRemark());
        furnaceRecordMapper.insert(record);
        Map<Long, String> categoryNameMap = getCategoryNameMap();
        return convertToDTO(record, categoryNameMap);
    }

    public FurnaceRecordDTO update(FurnaceRecordDTO dto) {
        FurnaceRecord record = furnaceRecordMapper.selectById(dto.getId());
        if (record == null) {
            throw new RuntimeException("记录不存在");
        }
        if (dto.getSmeltMaterial() != null) {
            record.setSmeltMaterial(dto.getSmeltMaterial());
        }
        if (dto.getFuelName() != null) {
            record.setFuelName(dto.getFuelName());
        }
        if (dto.getFuelCount() != null) {
            record.setFuelCount(dto.getFuelCount());
        }
        if (dto.getRemark() != null) {
            record.setRemark(dto.getRemark());
        }
        if (dto.getCategoryId() != null) {
            record.setCategoryId(dto.getCategoryId());
        }
        furnaceRecordMapper.updateById(record);
        Map<Long, String> categoryNameMap = getCategoryNameMap();
        return convertToDTO(record, categoryNameMap);
    }

    public void delete(Long id) {
        furnaceRecordMapper.deleteById(id);
    }

    private Map<Long, String> getCategoryNameMap() {
        List<FurnaceCategory> categories = furnaceCategoryMapper.selectList(
                new LambdaQueryWrapper<FurnaceCategory>().eq(FurnaceCategory::getDeleted, 0)
        );
        return categories.stream().collect(Collectors.toMap(FurnaceCategory::getId, FurnaceCategory::getName));
    }

    private FurnaceRecordDTO convertToDTO(FurnaceRecord record, Map<Long, String> categoryNameMap) {
        FurnaceRecordDTO dto = new FurnaceRecordDTO();
        dto.setId(record.getId());
        dto.setCategoryId(record.getCategoryId());
        dto.setCategoryName(categoryNameMap.getOrDefault(record.getCategoryId(), ""));
        dto.setSmeltMaterial(record.getSmeltMaterial());
        dto.setFuelName(record.getFuelName());
        dto.setFuelCount(record.getFuelCount());
        dto.setRemark(record.getRemark());
        if (record.getCreatedAt() != null) {
            dto.setCreatedAt(record.getCreatedAt().format(DateTimeFormatter.ofPattern("yyyy-MM-dd HH:mm:ss")));
        }
        return dto;
    }
}
