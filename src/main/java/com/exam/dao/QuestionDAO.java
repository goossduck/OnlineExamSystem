package com.exam.dao;

import com.exam.entity.Question;

import java.util.List;

public interface QuestionDAO {
    void save(Question question);
    void update(Question question);
    void delete(Long id);
    Question findById(Long id);
    List<Question> findAll();
    List<Question> findByType(Integer type);
    List<Question> findByDifficulty(String difficulty);
    List<Question> findBySubject(String subject);
    List<Question> findByKnowledge(String knowledge);
    List<Question> findByConditions(Integer type, String difficulty, String subject, String knowledge);
    List<Question> findRandomByType(Integer type, int count);
    
    // 统计方法
    long count();
}