package com.createmagic.cointracker.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.createmagic.cointracker.entity.UserInfo;
import org.apache.ibatis.annotations.Mapper;

@Mapper
public interface UserInfoMapper extends BaseMapper<UserInfo> {
}
