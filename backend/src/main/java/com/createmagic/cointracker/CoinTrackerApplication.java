package com.createmagic.cointracker;

import cn.dev33.satoken.SaManager;
import org.mybatis.spring.annotation.MapperScan;
import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;

@SpringBootApplication
@MapperScan(basePackages = {"com.createmagic.cointracker.mapper"})
public class CoinTrackerApplication {
    public static void main(String[] args) {
        SpringApplication.run(CoinTrackerApplication.class, args);
        System.out.println("Sa-Token 配置: " + SaManager.getConfig());
    }
}
