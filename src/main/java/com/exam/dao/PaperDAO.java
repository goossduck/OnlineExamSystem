package com.exam.dao;

import com.exam.entity.Paper;
import com.exam.entity.PaperQuestion;

import java.util.Date;
import java.util.List;

public interface PaperDAO {
    void save(Paper paper);
    void update(Paper paper);
    void delete(Long id);
    Paper findById(Long id);
    List<Paper> findAll();
    List<Paper> findByCreateUser(Long userId);
    List<Paper> findAvailableExams(Long studentId, Date now);
    void savePaperQuestion(PaperQuestion pq);
    
    // 统计方法
    long count();
    long countPublished();
}