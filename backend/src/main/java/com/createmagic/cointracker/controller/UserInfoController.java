package com.createmagic.cointracker.controller;

import com.createmagic.cointracker.dto.UserInfoDTO;
import com.createmagic.cointracker.service.UserInfoService;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/api/user")
@RequiredArgsConstructor
public class UserInfoController {
    private final UserInfoService userInfoService;

    @GetMapping("/info")
    public ResponseEntity<UserInfoDTO> getUserInfo() {
        UserInfoDTO userInfo = userInfoService.getUserInfo();
        if (userInfo == null) {
            return ResponseEntity.notFound().build();
        }
        return ResponseEntity.ok(userInfo);
    }

    @PutMapping("/update")
    public ResponseEntity<String> updateUserInfo(@RequestBody UserInfoDTO userInfoDTO){
        userInfoService.updateUserInfo(userInfoDTO);
        return ResponseEntity.ok("更新个人信息成功");
    }
}
