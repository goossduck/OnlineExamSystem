package com.exam.service.impl;

import com.exam.dao.ExamRecordDAO;
import com.exam.dao.impl.ExamRecordDAOImpl;
import com.exam.entity.ExamRecord;
import com.exam.service.ScoreService;

import java.util.*;
import java.util.stream.Collectors;

public class ScoreServiceImpl implements ScoreService {
    private ExamRecordDAO examRecordDAO = new ExamRecordDAOImpl();

    @Override
    public List<ExamRecord> getStudentScores(Long studentId) {
        return examRecordDAO.findByStudentId(studentId);
    }

    @Override
    public ExamRecord getScoreDetail(Long examRecordId) {
        return examRecordDAO.findById(examRecordId);
    }

    @Override
    public List<ExamRecord> getAllScores() {
        return examRecordDAO.findAll();
    }

    @Override
    public Map<String, Object> getStatistics(Long paperId) {
        List<ExamRecord> records;
        if (paperId == null) {
            records = examRecordDAO.findAll();
        } else {
            records = examRecordDAO.findByPaperId(paperId);
        }

        List<Double> scores = records.stream()
                .filter(r -> r.getScore() != null)
                .map(ExamRecord::getScore)
                .sorted()
                .collect(Collectors.toList());

        Map<String, Object> stats = new HashMap<>();

        if (scores.isEmpty()) {
            stats.put("count", 0);
            stats.put("maxScore", 0.0);
            stats.put("minScore", 0.0);
            stats.put("avgScore", 0.0);
            stats.put("passRate", 0.0);
            return stats;
        }

        int count = scores.size();
        double maxScore = scores.get(scores.size() - 1);
        double minScore = scores.get(0);
        double avgScore = scores.stream().mapToDouble(Double::doubleValue).average().orElse(0);
        long passCount = scores.stream().filter(s -> s >= 60).count();
        double passRate = (double) passCount / count * 100;

        stats.put("count", count);
        stats.put("maxScore", maxScore);
        stats.put("minScore", minScore);
        stats.put("avgScore", Math.round(avgScore * 100.0) / 100.0);
        stats.put("passRate", Math.round(passRate * 100.0) / 100.0);
        stats.put("scores", scores);

        return stats;
    }
    
    @Override
    public long getExamCount() {
        return examRecordDAO.count();
    }
    
    @Override
    public long getAverageScore() {
        List<ExamRecord> records = examRecordDAO.findAll();
        if (records.isEmpty()) {
            return 0;
        }
        double avg = records.stream()
                .filter(r -> r.getScore() != null)
                .mapToDouble(ExamRecord::getScore)
                .average()
                .orElse(0);
        return Math.round(avg);
    }
    
    @Override
    public long getRecentExamCount(int days) {
        return examRecordDAO.countRecent(days);
    }
}