package com.exam.service.impl;

import com.exam.dao.PaperDAO;
import com.exam.dao.QuestionDAO;
import com.exam.dao.impl.PaperDAOImpl;
import com.exam.dao.impl.QuestionDAOImpl;
import com.exam.entity.Paper;
import com.exam.entity.PaperQuestion;
import com.exam.entity.Question;
import com.exam.service.PaperService;

import java.util.ArrayList;
import java.util.Date;
import java.util.List;

public class PaperServiceImpl implements PaperService {
    private PaperDAO paperDAO = new PaperDAOImpl();
    private QuestionDAO questionDAO = new QuestionDAOImpl();

    @Override
    public void createPaper(Paper paper) {
        paperDAO.save(paper);
    }

    @Override
    public void updatePaper(Paper paper) {
        paperDAO.update(paper);
    }

    @Override
    public void deletePaper(Long id) {
        paperDAO.delete(id);
    }

    @Override
    public Paper getPaperById(Long id) {
        return paperDAO.findById(id);
    }

    @Override
    public List<Paper> getAllPapers() {
        return paperDAO.findAll();
    }

    @Override
    public List<Paper> getPapersByUser(Long userId) {
        return paperDAO.findByCreateUser(userId);
    }

    @Override
    public List<Paper> getAvailableExams(Long studentId) {
        return paperDAO.findAvailableExams(studentId, new Date());
    }

    @Override
    public void generateRandomPaper(String paperName, int singleCount, int multiCount, int judgeCount, int fillCount,
                                    Integer duration, Date startTime, Date endTime, Long createUser) {
        List<PaperQuestion> paperQuestions = new ArrayList<>();
        double totalScore = 0;
        int order = 1;

        if (singleCount > 0) {
            List<Question> singleQuestions = questionDAO.findRandomByType(1, singleCount);
            for (Question q : singleQuestions) {
                PaperQuestion pq = new PaperQuestion();
                pq.setQuestionId(q.getId());
                pq.setQuestionScore(q.getScore());
                pq.setQuestionOrder(order++);
                pq.setQuestion(q);
                paperQuestions.add(pq);
                totalScore += q.getScore();
            }
        }

        if (multiCount > 0) {
            List<Question> multiQuestions = questionDAO.findRandomByType(2, multiCount);
            for (Question q : multiQuestions) {
                PaperQuestion pq = new PaperQuestion();
                pq.setQuestionId(q.getId());
                pq.setQuestionScore(q.getScore());
                pq.setQuestionOrder(order++);
                pq.setQuestion(q);
                paperQuestions.add(pq);
                totalScore += q.getScore();
            }
        }

        if (judgeCount > 0) {
            List<Question> judgeQuestions = questionDAO.findRandomByType(3, judgeCount);
            for (Question q : judgeQuestions) {
                PaperQuestion pq = new PaperQuestion();
                pq.setQuestionId(q.getId());
                pq.setQuestionScore(q.getScore());
                pq.setQuestionOrder(order++);
                pq.setQuestion(q);
                paperQuestions.add(pq);
                totalScore += q.getScore();
            }
        }

        if (fillCount > 0) {
            List<Question> fillQuestions = questionDAO.findRandomByType(4, fillCount);
            for (Question q : fillQuestions) {
                PaperQuestion pq = new PaperQuestion();
                pq.setQuestionId(q.getId());
                pq.setQuestionScore(q.getScore());
                pq.setQuestionOrder(order++);
                pq.setQuestion(q);
                paperQuestions.add(pq);
                totalScore += q.getScore();
            }
        }

        Paper paper = new Paper();
        paper.setPaperName(paperName);
        paper.setDuration(duration);
        paper.setTotalScore(totalScore);
        paper.setStartTime(startTime);
        paper.setEndTime(endTime);
        paper.setCreateUser(createUser);
        paper.setCreateTime(new Date());
        paper.setPaperQuestions(paperQuestions);

        paperDAO.save(paper);
    }

    @Override
    public void publishPaper(Long paperId, Date startTime, Date endTime) {
        Paper paper = paperDAO.findById(paperId);
        if (paper != null) {
            paper.setStartTime(startTime);
            paper.setEndTime(endTime);
            paperDAO.update(paper);
        }
    }
    
    @Override
    public void createManualPaper(String paperName, List<Long> questionIds, Integer duration,
                                 Date startTime, Date endTime, Long createUser) {
        List<PaperQuestion> paperQuestions = new ArrayList<>();
        double totalScore = 0;
        int order = 1;
        
        // 获取所有选中的题目
        for (Long questionId : questionIds) {
            Question question = questionDAO.findById(questionId);
            if (question != null) {
                PaperQuestion pq = new PaperQuestion();
                pq.setQuestionId(question.getId());
                pq.setQuestionScore(question.getScore());
                pq.setQuestionOrder(order++);
                pq.setQuestion(question);
                paperQuestions.add(pq);
                totalScore += question.getScore();
            }
        }
        
        // 创建试卷
        Paper paper = new Paper();
        paper.setPaperName(paperName);
        paper.setDuration(duration);
        paper.setTotalScore(totalScore);
        paper.setStartTime(startTime);
        paper.setEndTime(endTime);
        paper.setCreateUser(createUser);
        paper.setCreateTime(new Date());
        paper.setPaperQuestions(paperQuestions);
        
        paperDAO.save(paper);
    }
    
    @Override
    public long getPaperCount() {
        return paperDAO.count();
    }
    
    @Override
    public long getPublishedPaperCount() {
        return paperDAO.countPublished();
    }
}