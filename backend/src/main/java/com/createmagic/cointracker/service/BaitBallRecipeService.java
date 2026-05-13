package com.createmagic.cointracker.service;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.createmagic.cointracker.dto.BaitBallRecipeDTO;
import com.createmagic.cointracker.entity.BaitBallRecipe;
import com.createmagic.cointracker.mapper.BaitBallRecipeMapper;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;

import java.time.format.DateTimeFormatter;
import java.util.List;

@Service
@RequiredArgsConstructor
public class BaitBallRecipeService {

    private final BaitBallRecipeMapper baitBallRecipeMapper;

    private static final DateTimeFormatter DATE_FORMATTER = DateTimeFormatter.ofPattern("yyyy-MM-dd HH:mm:ss");

    public List<BaitBallRecipeDTO> listAll() {
        LambdaQueryWrapper<BaitBallRecipe> wrapper = new LambdaQueryWrapper<>();
        wrapper.eq(BaitBallRecipe::getDeleted, 0)
                .orderByAsc(BaitBallRecipe::getSortOrder);
        return baitBallRecipeMapper.selectList(wrapper).stream()
                .map(this::convertToDTO)
                .toList();
    }

    private BaitBallRecipeDTO convertToDTO(BaitBallRecipe recipe) {
        BaitBallRecipeDTO dto = new BaitBallRecipeDTO();
        dto.setId(recipe.getId());
        dto.setName(recipe.getName());
        dto.setRuneCrystalCost(recipe.getRuneCrystalCost());
        dto.setBrokenPearlCost(recipe.getBrokenPearlCost());
        dto.setCrustaceanCost(recipe.getCrustaceanCost());
        dto.setCrustaceanType(recipe.getCrustaceanType());
        dto.setDurationHours(recipe.getDurationHours());
        dto.setSortOrder(recipe.getSortOrder());
        dto.setCreatedAt(recipe.getCreatedAt().format(DATE_FORMATTER));
        return dto;
    }
}
