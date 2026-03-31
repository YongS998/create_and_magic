package com.createmagic.cointracker.service;

import cn.dev33.satoken.stp.StpUtil;
import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.createmagic.cointracker.dto.PetHeartDTO;
import com.createmagic.cointracker.entity.PetHeart;
import com.createmagic.cointracker.mapper.PetHeartMapper;
import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import lombok.RequiredArgsConstructor;
import org.springframework.ai.chat.client.ChatClient;
import org.springframework.ai.chat.model.ChatResponse;
import org.springframework.stereotype.Service;

import java.time.LocalDate;
import java.time.format.DateTimeFormatter;
import java.util.*;
import java.util.stream.Collectors;

@Service
@RequiredArgsConstructor
public class PetHeartService {

    private final PetHeartMapper petHeartMapper;
    private final ChatClient client;

    public List<PetHeartDTO> listAll(String characterName, String dateStr) {
        Long userId = StpUtil.getLoginIdAsLong();
        LambdaQueryWrapper<PetHeart> wrapper = new LambdaQueryWrapper<>();
        wrapper.eq(PetHeart::getUserId, userId)
                .eq(PetHeart::getDeleted, 0);
        if (characterName != null && !characterName.isEmpty()) {
            wrapper.like(PetHeart::getCharacterName, characterName);
        }
        if (dateStr != null && !dateStr.isEmpty()) {
            wrapper.eq(PetHeart::getDate, LocalDate.parse(dateStr));
        }
        wrapper.orderByDesc(PetHeart::getDate)
                .orderByDesc(PetHeart::getCreatedAt);
        List<PetHeart> records = petHeartMapper.selectList(wrapper);
        return records.stream().map(this::convertToDTO).toList();
    }

    public List<Map<String, Object>> getDailyStats() {
        Long userId = StpUtil.getLoginIdAsLong();
        LambdaQueryWrapper<PetHeart> wrapper = new LambdaQueryWrapper<>();
        wrapper.eq(PetHeart::getUserId, userId)
                .eq(PetHeart::getDeleted, 0)
                .orderByAsc(PetHeart::getDate);
        List<PetHeart> records = petHeartMapper.selectList(wrapper);

        Map<String, Integer> dailyCount = records.stream()
                .collect(Collectors.groupingBy(
                        r -> r.getDate().format(DateTimeFormatter.ISO_LOCAL_DATE),
                        LinkedHashMap::new,
                        Collectors.summingInt(PetHeart::getCount)));

        return dailyCount.entrySet().stream()
                .map(entry -> {
                    Map<String, Object> map = new LinkedHashMap<>();
                    map.put("date", entry.getKey());
                    map.put("count", entry.getValue());
                    return map;
                })
                .toList();
    }

    public List<Map<String, Object>> getCharacterRanking() {
        Long userId = StpUtil.getLoginIdAsLong();
        LambdaQueryWrapper<PetHeart> wrapper = new LambdaQueryWrapper<>();
        wrapper.eq(PetHeart::getUserId, userId)
                .eq(PetHeart::getDeleted, 0);
        List<PetHeart> records = petHeartMapper.selectList(wrapper);

        Map<String, Integer> charCount = records.stream()
                .collect(Collectors.groupingBy(
                        PetHeart::getCharacterName,
                        Collectors.summingInt(PetHeart::getCount)));

        return charCount.entrySet().stream()
                .sorted((a, b) -> b.getValue().compareTo(a.getValue()))
                .map(entry -> {
                    Map<String, Object> map = new LinkedHashMap<>();
                    map.put("characterName", entry.getKey());
                    map.put("count", entry.getValue());
                    return map;
                })
                .toList();
    }

    public PetHeartDTO create(PetHeartDTO dto) {
        Long userId = StpUtil.getLoginIdAsLong();
        LocalDate date = LocalDate.parse(dto.getDate());
        String characterName = dto.getCharacterName();
        int addCount = dto.getCount() != null ? dto.getCount() : 1;

        LambdaQueryWrapper<PetHeart> wrapper = new LambdaQueryWrapper<>();
        wrapper.eq(PetHeart::getUserId, userId)
                .eq(PetHeart::getCharacterName, characterName)
                .eq(PetHeart::getDate, date)
                .eq(PetHeart::getDeleted, 0);
        PetHeart existing = petHeartMapper.selectOne(wrapper);

        if (existing != null) {
            existing.setCount(existing.getCount() + addCount);
            petHeartMapper.updateById(existing);
            return convertToDTO(existing);
        }

        PetHeart record = new PetHeart();
        record.setUserId(userId);
        record.setDate(date);
        record.setCharacterName(characterName);
        record.setCount(addCount);
        record.setAccountRemark(dto.getAccountRemark());
        petHeartMapper.insert(record);
        return convertToDTO(record);
    }

    public void delete(Long id) {
        Long userId = StpUtil.getLoginIdAsLong();
        PetHeart record = petHeartMapper.selectById(id);
        if (record != null && record.getUserId().equals(userId)) {
            petHeartMapper.deleteById(id);
        }
    }

    private PetHeartDTO convertToDTO(PetHeart record) {
        PetHeartDTO dto = new PetHeartDTO();
        dto.setId(record.getId());
        dto.setDate(record.getDate().format(DateTimeFormatter.ISO_LOCAL_DATE));
        dto.setCharacterName(record.getCharacterName());
        dto.setCount(record.getCount());
        dto.setAccountRemark(record.getAccountRemark());
        dto.setCreatedAt(record.getCreatedAt().format(DateTimeFormatter.ofPattern("yyyy-MM-dd HH:mm:ss")));
        return dto;
    }

    public List<Map<String, Object>> aiBatchGenerate(String userMessage) {
        //1.将用户添加宠物之心获取的自然语言交给大模型解析，大模型返回json数据
        String systemPrompt = buildPrompt();

        System.out.println(userMessage);

        ChatResponse chatResponse = client.prompt()
                .system(systemPrompt)
                .user(userMessage)
                .call()
                .chatResponse();
        String content = chatResponse.getResults().get(1).getOutput().getText();

        //2.解析大模型返回的json数据，
        List<Map<String,Object>> petHeartList = new ArrayList<>();
        try {
            ObjectMapper objectMapper = new ObjectMapper();
            JsonNode jsonNode = objectMapper.readTree(content);
            if (jsonNode.isArray()){
                for (JsonNode node : jsonNode) {
                    Map<String,Object> record = new HashMap<>();
                    record.put("character_name",node.path("character_name").asText());
                    record.put("count",node.path("count").asInt(1));
                    if (node.has("account_remark")){
                        record.put("account_remark",node.path("account_remark").asText());
                    }
                    petHeartList.add(record);
                }
            }
        }catch (Exception e){
            throw new RuntimeException("json字符串解析失败"+e.getMessage());
        }

        //3.返回给前端
        return petHeartList;
    }

    private String buildPrompt(){
        return """
                你是一个《创造与魔法》游戏助手。用户会用自然语言描述宠物之心的获取情况，你需要解析并返回 JSON 数组。
                
                【字段说明】
                - character_name (string, 必填): 游戏角色名，如“终有结果”“终有结果2”。
                - count (int, 必填): 获得宠物之心的次数，默认为 1。
                - account_remark (string, 可选): 备注信息，牛之心，水豚之心等。若用户未提供则省略该字段。
                
                【规则】
                2. 支持一条消息中包含多条记录，例如“张三打了2个，李四打了1个”。
                3. 只输出 JSON 数组，不要输出任何其他文字、解释或 Markdown 标记。
                4. 如果用户只描述了一条记录，也输出包含一个对象的数组。
                
                【示例】
                用户输入：终有结果获得了牛之心。
                输出：[{"character_name": "终有结果", "count": 1, "account_remark": "牛之心"}]
                
                请严格按照以上格式输出。
                """;
    }

    public void batchAdd(List<PetHeartDTO> petHeartDTOS) {
        if (petHeartDTOS.isEmpty()){
            throw new RuntimeException("记录为空，无法添加");
        }
        for (PetHeartDTO petHeartDTO : petHeartDTOS) {
            create(petHeartDTO);
        }
    }
}
