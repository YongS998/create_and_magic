package com.createmagic.cointracker.config;

import lombok.Getter;

/**
 * 业务异常：用于在业务逻辑中显式抛出错误并控制 HTTP 状态码。
 * 例如：用户名已存在、金币余额不足、操作不被允许等。
 */
@Getter
public class BusinessException extends RuntimeException {

    private final int status;

    public BusinessException(String message) {
        super(message);
        this.status = 400;
    }

    public BusinessException(int status, String message) {
        super(message);
        this.status = status;
    }

    public static BusinessException of(String message) {
        return new BusinessException(message);
    }

    public static BusinessException of(int status, String message) {
        return new BusinessException(status, message);
    }
}
