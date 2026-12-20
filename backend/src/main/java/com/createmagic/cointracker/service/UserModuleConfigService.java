package com.createmagic.cointracker.service;

import cn.dev33.satoken.stp.StpUtil;
import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.createmagic.cointracker.config.ModuleConfig;
import com.createmagic.cointracker.entity.UserModuleConfig;
import com.createmagic.cointracker.mapper.UserModuleConfigMapper;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;

import java.time.LocalDateTime;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.concurrent.ConcurrentHashMap;

@Slf4j
@Service
@RequiredArgsConstructor
public class UserModuleConfigService {

    private final UserModuleConfigMapper userModuleConfigMapper;

    private final Map<Long, Map<String, UserModuleConfig>> USER_CONFIG_CACHE = new ConcurrentHashMap<>();

    public Map<String, UserModuleConfig> getModuleConfigs(Long userId) {
        if (userId == null) {
            userId = StpUtil.getLoginIdAsLong();
        }
        return USER_CONFIG_CACHE.computeIfAbsent(userId, id -> loadAndCacheConfigs(id));
    }

    public Map<String, UserModuleConfig> reloadAndGetConfigs(Long userId) {
        USER_CONFIG_CACHE.remove(userId);
        return loadAndCacheConfigs(userId);
    }

    public void updateUserConfigs(Long userId, List<UserModuleConfig> configs) {
        if (userId == null) {
            userId = StpUtil.getLoginIdAsLong();
        }
        for (UserModuleConfig config : configs) {
            config.setUserId(userId);
            UserModuleConfig existing = userModuleConfigMapper.selectOne(
                new LambdaQueryWrapper<UserModuleConfig>()
                    .eq(UserModuleConfig::getUserId, userId)
                    .eq(UserModuleConfig::getModuleCode, config.getModuleCode())
                    .eq(UserModuleConfig::getDeleted, 0)
            );
            if (existing != null) {
                existing.setIsReadable(config.getIsReadable());
                existing.setIsWritable(config.getIsWritable());
                existing.setUpdatedAt(LocalDateTime.now());
                userModuleConfigMapper.updateById(existing);
            } else {
                config.setCreatedAt(LocalDateTime.now());
                config.setUpdatedAt(LocalDateTime.now());
                config.setDeleted(0);
                userModuleConfigMapper.insert(config);
            }
        }
        USER_CONFIG_CACHE.remove(userId);
    }

    public void removeUserCache(Long userId) {
        USER_CONFIG_CACHE.remove(userId);
    }

    private Map<String, UserModuleConfig> loadAndCacheConfigs(Long userId) {
        Map<String, UserModuleConfig> cache = new HashMap<>();

        LambdaQueryWrapper<UserModuleConfig> wrapper = new LambdaQueryWrapper<>();
        wrapper.eq(UserModuleConfig::getUserId, userId)
               .eq(UserModuleConfig::getDeleted, 0);

        List<UserModuleConfig> configs = userModuleConfigMapper.selectList(wrapper);
        for (UserModuleConfig config : configs) {
            cache.put(config.getModuleCode(), config);
        }

        for (String moduleCode : ModuleConfig.ALL_MODULES.keySet()) {
            if (!cache.containsKey(moduleCode)) {
                UserModuleConfig defaultConfig = new UserModuleConfig();
                defaultConfig.setUserId(userId);
                defaultConfig.setModuleCode(moduleCode);
                defaultConfig.setIsReadable(1);
                defaultConfig.setIsWritable(1);
                defaultConfig.setDeleted(0);
                cache.put(moduleCode, defaultConfig);
            }
        }

        return cache;
    }
}
