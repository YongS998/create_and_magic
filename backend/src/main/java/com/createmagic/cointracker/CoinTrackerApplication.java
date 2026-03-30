package com.createmagic.cointracker;

import org.mybatis.spring.annotation.MapperScan;
import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;

@SpringBootApplication
@MapperScan(basePackages = {"com.createmagic.cointracker.mapper"})
public class CoinTrackerApplication {
    public static void main(String[] args) {
        SpringApplication.run(CoinTrackerApplication.class, args);
    }
}
