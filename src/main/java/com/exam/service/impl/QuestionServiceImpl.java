package com.exam.service.impl;

import com.exam.dao.QuestionDAO;
import com.exam.dao.impl.QuestionDAOImpl;
import com.exam.entity.Question;
import com.exam.service.QuestionService;

import java.util.List;
import java.util.stream.Collectors;

public class QuestionServiceImpl implements QuestionService {
    private QuestionDAO questionDAO = new QuestionDAOImpl();

    @Override
    public void addQuestion(Question question) {
        questionDAO.save(question);
    }

    @Override
    public void updateQuestion(Question question) {
        questionDAO.update(question);
    }

    @Override
    public void deleteQuestion(Long id) {
        questionDAO.delete(id);
    }

    @Override
    public Question getQuestionById(Long id) {
        return questionDAO.findById(id);
    }

    @Override
    public List<Question> getAllQuestions() {
        return questionDAO.findAll();
    }

    @Override
    public List<Question> findByConditions(Integer type, String difficulty, String subject, String knowledge) {
        return questionDAO.findByConditions(type, difficulty, subject, knowledge);
    }

    @Override
    public List<Question> findRandomByType(Integer type, int count) {
        return questionDAO.findRandomByType(type, count);
    }

    @Override
    public List<String> getAllSubjects() {
        return questionDAO.findAll().stream()
                .map(Question::getSubject)
                .distinct()
                .collect(Collectors.toList());
    }

    @Override
    public List<String> getAllKnowledge() {
        return questionDAO.findAll().stream()
                .map(Question::getKnowledge)
                .distinct()
                .collect(Collectors.toList());
    }
    
    @Override
    public long getQuestionCount() {
        return questionDAO.count();
    }
}