package com.exam.service;

import com.exam.entity.ExamRecord;

import java.util.List;
import java.util.Map;

public interface ExamService {
    ExamRecord startExam(Long studentId, Long paperId);
    void submitExam(Long examRecordId, Map<Long, String> answers);
    ExamRecord getExamRecordById(Long id);
    List<ExamRecord> getExamRecordsByStudent(Long studentId);
    List<ExamRecord> getExamRecordsByPaper(Long paperId);
}