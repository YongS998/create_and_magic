package com.createmagic.cointracker.config;

import org.springframework.ai.anthropic.AnthropicChatModel;
import org.springframework.ai.chat.client.ChatClient;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;

/**
 * 功能：
 * 作者：YongS
 * 日期：2026/3/31 10:45
 */
@Configuration
public class AiConfig {

    @Bean
    public ChatClient client(AnthropicChatModel chatModel){
        return ChatClient.builder(chatModel)
                .defaultSystem("""
                        你是一个《创造与魔法》游戏助手。
                        你的职责是：
                        1. 解析用户关于宠物之心获取的自然语言，调用 recordPetHeart 工具记录。
                        2. 解析用户关于游戏目标（攒金币开礼盒等）的问题，提供预测和建议。
                        3. 请以markdown的格式返回内容
                        请严格按照描述，不要编造数据。
                        """)
                .build();
    }

}
