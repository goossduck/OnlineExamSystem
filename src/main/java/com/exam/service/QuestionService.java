package com.exam.service;

import com.exam.entity.Question;

import java.util.List;

public interface QuestionService {
    void addQuestion(Question question);
    void updateQuestion(Question question);
    void deleteQuestion(Long id);
    Question getQuestionById(Long id);
    List<Question> getAllQuestions();
    List<Question> findByConditions(Integer type, String difficulty, String subject, String knowledge);
    List<Question> findRandomByType(Integer type, int count);
    List<String> getAllSubjects();
    List<String> getAllKnowledge();
    
    // 统计方法
    long getQuestionCount();
}