package com.exam.service;

import com.exam.entity.ExamRecord;

import java.util.List;
import java.util.Map;

public interface ScoreService {
    List<ExamRecord> getStudentScores(Long studentId);
    ExamRecord getScoreDetail(Long examRecordId);
    List<ExamRecord> getAllScores();
    Map<String, Object> getStatistics(Long paperId);
    
    // 统计方法
    long getExamCount();
    long getAverageScore();
    long getRecentExamCount(int days);
}