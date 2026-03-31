package com.createmagic.cointracker.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.createmagic.cointracker.entity.CoinRecord;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;
import org.apache.ibatis.annotations.Select;

import java.time.LocalDate;
import java.util.List;

@Mapper
public interface CoinRecordMapper extends BaseMapper<CoinRecord> {
  @Select("SELECT * FROM coin_record WHERE user_id = #{userId} ORDER BY date DESC")
  List<CoinRecord> findByUserIdOrderByDateDesc(Long userId);

  @Select("SELECT * FROM coin_record WHERE user_id = #{userId} AND date = #{date}")
  CoinRecord findByUserIdAndDate(@Param("userId") Long userId, @Param("date") LocalDate date);

  @Select("select avg(balance_change) from coin_record where user_id = #{userId} and date >= curdate() - interval 7 day")
  Long findAverageBalanceByWeek(@Param("userId")Long userId);
}
