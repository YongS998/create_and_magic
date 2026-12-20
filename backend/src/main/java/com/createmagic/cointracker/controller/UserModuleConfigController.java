package com.createmagic.cointracker.controller;

import cn.dev33.satoken.stp.StpUtil;
import com.createmagic.cointracker.entity.UserModuleConfig;
import com.createmagic.cointracker.service.UserModuleConfigService;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.stream.Collectors;

@RestController
@RequestMapping("/api/user/config")
@RequiredArgsConstructor
public class UserModuleConfigController {

    private final UserModuleConfigService userModuleConfigService;

    @GetMapping("/list")
    public ResponseEntity<List<Map<String, Object>>> getModuleConfigs() {
        Long userId = StpUtil.getLoginIdAsLong();
        Map<String, UserModuleConfig> configs = userModuleConfigService.getModuleConfigs(userId);

        List<Map<String, Object>> result = configs.values().stream()
            .map(config -> {
                Map<String, Object> item = new HashMap<>();
                item.put("moduleCode", config.getModuleCode());
                item.put("isReadable", config.getIsReadable());
                item.put("isWritable", config.getIsWritable());
                return item;
            })
            .collect(Collectors.toList());

        return ResponseEntity.ok(result);
    }

    @PostMapping("/update")
    public ResponseEntity<String> updateModuleConfigs(@RequestBody List<UserModuleConfig> configs) {
        Long userId = StpUtil.getLoginIdAsLong();
        userModuleConfigService.updateUserConfigs(userId, configs);
        return ResponseEntity.ok("更新模块配置成功");
    }
}
