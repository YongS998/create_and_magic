package com.createmagic.cointracker.service;

import cn.dev33.satoken.stp.StpUtil;
import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.createmagic.cointracker.dto.CoinRecordDTO;
import com.createmagic.cointracker.entity.CoinRecord;
import com.createmagic.cointracker.entity.UserInfo;
import com.createmagic.cointracker.mapper.CoinRecordMapper;
import com.createmagic.cointracker.mapper.UserInfoMapper;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDate;
import java.time.format.DateTimeFormatter;
import java.util.List;
import java.util.stream.Collectors;

@Service
@RequiredArgsConstructor
public class CoinRecordService {
    private final CoinRecordMapper coinRecordMapper;
    private final UserInfoMapper userInfoMapper;

    public List<CoinRecordDTO> getAllRecords() {
        Long userId = StpUtil.getLoginIdAsLong();
        List<CoinRecord> records = coinRecordMapper.findByUserIdOrderByDateDesc(userId);
        return records.stream().map(this::convertToDTO).collect(Collectors.toList());
    }

    @Transactional
    public CoinRecordDTO addRecord(Long balance) {
        Long userId = StpUtil.getLoginIdAsLong();
        UserInfo userInfo = userInfoMapper.selectById(userId);
        if (userInfo == null) {
            userInfo = new UserInfo();
            userInfo.setTotalBalance(balance);
            userInfoMapper.insert(userInfo);
        }

        LocalDate today = LocalDate.now();
        CoinRecord todayRecord = coinRecordMapper.findByUserIdAndDate(userId, today);
        CoinRecord yesterdayBalance = coinRecordMapper.findByUserIdAndDate(userId, today.minusDays(1L));

//        Long yesterdayBalance = getYesterdayBalance(userId, today);
        Long balanceChange = balance - yesterdayBalance.getTodayBalance();

        userInfo.setTotalBalance(balance);
        userInfoMapper.updateById(userInfo);

        if (todayRecord == null) {
            todayRecord = new CoinRecord();
            todayRecord.setUserId(userId);
            todayRecord.setDate(today);
            todayRecord.setTodayBalance(balance);
            todayRecord.setBalanceChange(balanceChange);
            coinRecordMapper.insert(todayRecord);
        } else {
            todayRecord.setBalanceChange(balanceChange);
            todayRecord.setTodayBalance(balance);
            coinRecordMapper.updateById(todayRecord);
        }

        return convertToDTO(todayRecord);
    }

    private Long getYesterdayBalance(Long userId, LocalDate currentDate) {
        LambdaQueryWrapper<CoinRecord> queryWrapper = new LambdaQueryWrapper<>();
        queryWrapper.eq(CoinRecord::getUserId, userId)
                .eq(CoinRecord::getDate, currentDate.minusDays(1L))
                .orderByDesc(CoinRecord::getDate)
                .last("LIMIT 1");
        CoinRecord previousRecord = coinRecordMapper.selectOne(queryWrapper);

        if (previousRecord != null) {
            return previousRecord.getBalanceChange();
        }

        return 0L;
    }

    private CoinRecordDTO convertToDTO(CoinRecord record) {
        CoinRecordDTO dto = new CoinRecordDTO();
        dto.setId(record.getId());
        dto.setUserId(record.getUserId());
        dto.setDate(record.getDate().format(DateTimeFormatter.ISO_LOCAL_DATE));
        dto.setBalanceChange(record.getBalanceChange());
        dto.setCreatedAt(record.getCreatedAt().format(DateTimeFormatter.ofPattern("yyyy-MM-dd HH:mm:ss")));
        return dto;
    }
}
