package com.exam.dao;

import com.exam.entity.ExamRecord;

import java.util.List;

public interface ExamRecordDAO {
    void save(ExamRecord examRecord);
    void update(ExamRecord examRecord);
    ExamRecord findById(Long id);
    List<ExamRecord> findByStudentId(Long studentId);
    List<ExamRecord> findByPaperId(Long paperId);
    ExamRecord findByStudentAndPaper(Long studentId, Long paperId);
    List<ExamRecord> findAll();
    
    // 统计方法
    long count();
    long countRecent(int days);
}