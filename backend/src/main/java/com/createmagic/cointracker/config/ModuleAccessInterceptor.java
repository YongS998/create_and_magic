package com.createmagic.cointracker.config;

import cn.dev33.satoken.stp.StpUtil;
import com.createmagic.cointracker.entity.UserModuleConfig;
import com.createmagic.cointracker.service.UserModuleConfigService;
import com.fasterxml.jackson.databind.ObjectMapper;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Component;
import org.springframework.web.servlet.HandlerInterceptor;

import java.util.Map;

@Slf4j
@Component
@RequiredArgsConstructor
public class ModuleAccessInterceptor implements HandlerInterceptor {

    private final UserModuleConfigService userModuleConfigService;
    private final ObjectMapper objectMapper;

    @Override
    public boolean preHandle(HttpServletRequest request, HttpServletResponse response, Object handler)
            throws Exception {
        String requestPath = request.getRequestURI();
        String method = request.getMethod();

        log.info("ModuleAccessInterceptor: START path={}, method={}", requestPath, method);

        String moduleCode = ModuleConfig.getModuleCodeByPath(requestPath);
        if (moduleCode == null) {
            log.info("ModuleAccessInterceptor: no module code for path={}, allow", requestPath);
            return true;
        }

        if ("OPTIONS".equalsIgnoreCase(method)) {
            log.info("ModuleAccessInterceptor: OPTIONS request, allow");
            return true;
        }

        if (!StpUtil.isLogin()) {
            log.info("ModuleAccessInterceptor: user not logged in, allow path={}", requestPath);
            return true;
        }

        Long userId = StpUtil.getLoginIdAsLong();
        log.info("ModuleAccessInterceptor: userId={}, moduleCode={}", userId, moduleCode);

        Map<String, UserModuleConfig> configs = userModuleConfigService.getModuleConfigs(userId);
        log.info("ModuleAccessInterceptor: configs size={}", configs.size());

        UserModuleConfig config = configs.get(moduleCode);

        if (config == null) {
            log.info("ModuleAccessInterceptor: no config for moduleCode={}, allow", moduleCode);
            return true;
        }

        log.info("ModuleAccessInterceptor: config found: moduleCode={}, isReadable={}, isWritable={}",
                moduleCode, config.getIsReadable(), config.getIsWritable());

        boolean isWriteMethod = "POST".equalsIgnoreCase(method)
                || "PUT".equalsIgnoreCase(method)
                || "DELETE".equalsIgnoreCase(method);

        if (isWriteMethod && config.getIsWritable() == 0) {
            log.warn("ModuleAccessInterceptor: WRITE blocked for moduleCode={}", moduleCode);
            writeErrorResponse(response, "该模块已被关闭，无法进行添加/修改/删除操作");
            return false;
        }

        if (!isWriteMethod && config.getIsReadable() == 0) {
            log.warn("ModuleAccessInterceptor: READ blocked for moduleCode={}", moduleCode);
            writeErrorResponse(response, "该模块已被关闭，无法查看数据");
            return false;
        }

        log.info("ModuleAccessInterceptor: END - allow access for moduleCode={}", moduleCode);
        return true;
    }

    private void writeErrorResponse(HttpServletResponse response, String message) throws Exception {
        response.setStatus(HttpServletResponse.SC_FORBIDDEN);
        response.setContentType("application/json;charset=UTF-8");
        response.getWriter().write(objectMapper.writeValueAsString(Map.of("message", message)));
    }
}
