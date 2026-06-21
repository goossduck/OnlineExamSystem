package com.exam.action;

import com.exam.entity.Question;
import com.exam.service.QuestionService;
import com.exam.service.impl.QuestionServiceImpl;
import com.opensymphony.xwork2.ActionSupport;

import java.util.Date;
import java.util.List;

public class QuestionAction extends ActionSupport {
    private QuestionService questionService = new QuestionServiceImpl();
    
    private Question question;
    private List<Question> questions;
    private String message;
    
    private Long id;
    private Integer type;
    private String difficulty;
    private String subject;
    private String knowledge;
    
    private List<String> subjects;
    private List<String> knowledgePoints;

    public String list() {
        subjects = questionService.getAllSubjects();
        knowledgePoints = questionService.getAllKnowledge();
        
        if (type != null || difficulty != null || (subject != null && !subject.isEmpty()) || (knowledge != null && !knowledge.isEmpty())) {
            questions = questionService.findByConditions(type, difficulty, subject, knowledge);
        } else {
            questions = questionService.getAllQuestions();
        }
        return SUCCESS;
    }

    public String add() {
        subjects = questionService.getAllSubjects();
        return SUCCESS;
    }

    public String save() {
        question.setCreateTime(new Date());
        questionService.addQuestion(question);
        return SUCCESS;
    }

    public String edit() {
        subjects = questionService.getAllSubjects();
        question = questionService.getQuestionById(id);
        return SUCCESS;
    }

    public String update() {
        questionService.updateQuestion(question);
        return SUCCESS;
    }

    public String delete() {
        try {
            questionService.deleteQuestion(id);
        } catch (Exception e) {
            message = "删除失败，该题目可能已被使用";
        }
        return SUCCESS;
    }

    public Question getQuestion() {
        return question;
    }

    public void setQuestion(Question question) {
        this.question = question;
    }

    public List<Question> getQuestions() {
        return questions;
    }

    public void setQuestions(List<Question> questions) {
        this.questions = questions;
    }

    public String getMessage() {
        return message;
    }

    public void setMessage(String message) {
        this.message = message;
    }

    public Integer getType() {
        return type;
    }

    public void setType(Integer type) {
        this.type = type;
    }

    public String getDifficulty() {
        return difficulty;
    }

    public void setDifficulty(String difficulty) {
        this.difficulty = difficulty;
    }

    public String getSubject() {
        return subject;
    }

    public void setSubject(String subject) {
        this.subject = subject;
    }

    public String getKnowledge() {
        return knowledge;
    }

    public void setKnowledge(String knowledge) {
        this.knowledge = knowledge;
    }

    public List<String> getSubjects() {
        return subjects;
    }

    public void setSubjects(List<String> subjects) {
        this.subjects = subjects;
    }

    public List<String> getKnowledgePoints() {
        return knowledgePoints;
    }

    public void setKnowledgePoints(List<String> knowledgePoints) {
        this.knowledgePoints = knowledgePoints;
    }

    public Long getId() {
        return id;
    }

    public void setId(Long id) {
        this.id = id;
    }
}