package com.createmagic.cointracker.controller;

import cn.dev33.satoken.stp.StpUtil;
import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.createmagic.cointracker.entity.UserInfo;
import com.createmagic.cointracker.mapper.UserInfoMapper;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.HashMap;
import java.util.Map;

@RestController
@RequestMapping("/api/auth")
@RequiredArgsConstructor
public class AuthController {

    private final UserInfoMapper userInfoMapper;

    @PostMapping("/register")
    public ResponseEntity<Map<String, Object>> register(@RequestBody RegisterRequest request) {
        LambdaQueryWrapper<UserInfo> queryWrapper = new LambdaQueryWrapper<>();
        queryWrapper.eq(UserInfo::getUsername, request.getUsername());
        UserInfo existingUser = userInfoMapper.selectOne(queryWrapper);

        if (existingUser != null) {
            return ResponseEntity.badRequest().body(Map.of("message", "用户名已存在"));
        }

        UserInfo userInfo = new UserInfo();
        userInfo.setUsername(request.getUsername());
        userInfo.setPassword(request.getPassword());
        userInfo.setTotalBalance(0L);
        userInfo.setMaxHealthPoints(100);
        userInfo.setMaxDefenseValue(10);
        userInfoMapper.insert(userInfo);

        StpUtil.login(userInfo.getId());

        Map<String, Object> result = new HashMap<>();
        result.put("message", "注册成功");
        result.put("token", StpUtil.getTokenValue());
        result.put("userId", userInfo.getId());
        result.put("username", userInfo.getUsername());
        return ResponseEntity.ok(result);
    }

    @PostMapping("/login")
    public ResponseEntity<Map<String, Object>> login(@RequestBody LoginRequest request) {
        LambdaQueryWrapper<UserInfo> queryWrapper = new LambdaQueryWrapper<>();
        queryWrapper.eq(UserInfo::getUsername, request.getUsername());
        UserInfo userInfo = userInfoMapper.selectOne(queryWrapper);

        if (userInfo == null || !userInfo.getPassword().equals(request.getPassword())) {
            return ResponseEntity.status(401).body(Map.of("message", "用户名或密码错误"));
        }

        StpUtil.login(userInfo.getId());

        Map<String, Object> result = new HashMap<>();
        result.put("message", "登录成功");
        result.put("token", StpUtil.getTokenValue());
        result.put("userId", userInfo.getId());
        result.put("username", userInfo.getUsername());
        return ResponseEntity.ok(result);
    }

    @PostMapping("/logout")
    public ResponseEntity<Map<String, Object>> logout() {
        StpUtil.logout();
        return ResponseEntity.ok(Map.of("message", "退出成功"));
    }

    @GetMapping("/check")
    public ResponseEntity<Map<String, Object>> checkLogin() {
        if (!StpUtil.isLogin()) {
            return ResponseEntity.status(401).body(Map.of("message", "未登录"));
        }
        Map<String, Object> result = new HashMap<>();
        result.put("login", true);
        result.put("userId", StpUtil.getLoginId());
        return ResponseEntity.ok(result);
    }

    public static class RegisterRequest {
        private String username;
        private String password;

        public String getUsername() { return username; }
        public void setUsername(String username) { this.username = username; }
        public String getPassword() { return password; }
        public void setPassword(String password) { this.password = password; }
    }

    public static class LoginRequest {
        private String username;
        private String password;

        public String getUsername() { return username; }
        public void setUsername(String username) { this.username = username; }
        public String getPassword() { return password; }
        public void setPassword(String password) { this.password = password; }
    }
}
