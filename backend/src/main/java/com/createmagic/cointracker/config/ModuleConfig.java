package com.createmagic.cointracker.config;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.util.HashMap;
import java.util.Map;
import java.util.concurrent.ConcurrentHashMap;

@Data
@AllArgsConstructor
@NoArgsConstructor
public class ModuleConfig {
    private String code;
    private String name;
    private String pathPrefix;

    public static final String MODULE_LEGENDARY_QUEST = "legendary_quest";
    public static final String MODULE_FURNACE = "furnace";
    public static final String MODULE_CHARACTER = "character";

    public static final Map<String, ModuleConfig> ALL_MODULES = new HashMap<>();
    static {
        ALL_MODULES.put(MODULE_LEGENDARY_QUEST, new ModuleConfig(MODULE_LEGENDARY_QUEST, "传说任务", "/api/legendary"));
        ALL_MODULES.put(MODULE_FURNACE, new ModuleConfig(MODULE_FURNACE, "熔炉工坊", "/api/furnace"));
        ALL_MODULES.put(MODULE_CHARACTER, new ModuleConfig(MODULE_CHARACTER, "角色管理", "/api/character"));
    }

    private static final Map<String, String> PATH_TO_MODULE = new HashMap<>();
    static {
        for (ModuleConfig mc : ALL_MODULES.values()) {
            PATH_TO_MODULE.put(mc.getPathPrefix(), mc.getCode());
        }
    }

    public static String getModuleCodeByPath(String requestPath) {
        for (Map.Entry<String, String> entry : PATH_TO_MODULE.entrySet()) {
            if (requestPath.startsWith(entry.getKey())) {
                return entry.getValue();
            }
        }
        return null;
    }
}
