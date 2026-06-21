package com.exam.dao;

import com.exam.entity.AnswerRecord;

import java.util.List;

public interface AnswerRecordDAO {
    void save(AnswerRecord answerRecord);
    void saveAll(List<AnswerRecord> answerRecords);
    List<AnswerRecord> findByExamRecordId(Long examRecordId);
}