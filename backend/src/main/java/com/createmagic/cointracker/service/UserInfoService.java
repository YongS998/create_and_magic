package com.createmagic.cointracker.service;

import cn.dev33.satoken.stp.StpUtil;
import com.createmagic.cointracker.dto.UserInfoDTO;
import com.createmagic.cointracker.entity.UserInfo;
import com.createmagic.cointracker.mapper.UserInfoMapper;
import lombok.RequiredArgsConstructor;
import org.springframework.beans.BeanUtils;
import org.springframework.stereotype.Service;

import java.time.format.DateTimeFormatter;

@Service
@RequiredArgsConstructor
public class UserInfoService {
  private final UserInfoMapper userInfoMapper;

  public UserInfoDTO getUserInfo() {
    Long userId = StpUtil.getLoginIdAsLong();
    UserInfo userInfo = userInfoMapper.selectById(userId);
    if (userInfo == null) {
      return null;
    }
    return convertToDTO(userInfo);
  }

  public void updateUserInfo(UserInfoDTO userInfoDTO) {
    Long userId = StpUtil.getLoginIdAsLong();
    UserInfo userInfo = userInfoMapper.selectById(userId);
    if (userInfo == null) {
      return;
    }
    if (userInfoDTO.getMaxHealthPoints() != null) {
      userInfo.setMaxHealthPoints(userInfoDTO.getMaxHealthPoints());
    }
    if (userInfoDTO.getMaxDefenseValue() != null) {
      userInfo.setMaxDefenseValue(userInfoDTO.getMaxDefenseValue());
    }
    userInfoMapper.updateById(userInfo);
  }

  private UserInfoDTO convertToDTO(UserInfo userInfo) {
    UserInfoDTO dto = new UserInfoDTO();
    dto.setId(userInfo.getId());
    dto.setUsername(userInfo.getUsername());
    dto.setTotalBalance(userInfo.getTotalBalance());
    dto.setMaxHealthPoints(userInfo.getMaxHealthPoints());
    dto.setMaxDefenseValue(userInfo.getMaxDefenseValue());
    dto.setCreatedAt(userInfo.getCreatedAt().format(DateTimeFormatter.ISO_LOCAL_DATE_TIME));
    dto.setUpdatedAt(userInfo.getUpdatedAt().format(DateTimeFormatter.ISO_LOCAL_DATE_TIME));
    return dto;
  }
}
