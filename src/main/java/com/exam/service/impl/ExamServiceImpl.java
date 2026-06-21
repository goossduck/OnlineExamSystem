package com.exam.service.impl;

import com.exam.dao.AnswerRecordDAO;
import com.exam.dao.ExamRecordDAO;
import com.exam.dao.PaperDAO;
import com.exam.dao.QuestionDAO;
import com.exam.dao.impl.AnswerRecordDAOImpl;
import com.exam.dao.impl.ExamRecordDAOImpl;
import com.exam.dao.impl.PaperDAOImpl;
import com.exam.dao.impl.QuestionDAOImpl;
import com.exam.entity.*;
import com.exam.service.ExamService;

import java.util.ArrayList;
import java.util.Date;
import java.util.List;
import java.util.Map;

public class ExamServiceImpl implements ExamService {
    private ExamRecordDAO examRecordDAO = new ExamRecordDAOImpl();
    private AnswerRecordDAO answerRecordDAO = new AnswerRecordDAOImpl();
    private PaperDAO paperDAO = new PaperDAOImpl();
    private QuestionDAO questionDAO = new QuestionDAOImpl();

    @Override
    public ExamRecord startExam(Long studentId, Long paperId) {
        Paper paper = paperDAO.findById(paperId);
        if (paper == null) {
            throw new RuntimeException("试卷不存在");
        }

        ExamRecord existingRecord = examRecordDAO.findByStudentAndPaper(studentId, paperId);
        if (existingRecord != null && "done".equals(existingRecord.getStatus())) {
            throw new RuntimeException("您已经完成了本次考试");
        }

        ExamRecord examRecord = new ExamRecord();
        examRecord.setStudentId(studentId);
        examRecord.setPaperId(paperId);
        examRecord.setStartTime(new Date());
        examRecord.setStatus("doing");

        examRecordDAO.save(examRecord);
        return examRecord;
    }

    @Override
    public void submitExam(Long examRecordId, Map<Long, String> answers) {
        ExamRecord examRecord = examRecordDAO.findById(examRecordId);
        if (examRecord == null) {
            throw new RuntimeException("考试记录不存在");
        }

        Paper paper = paperDAO.findById(examRecord.getPaperId());
        if (paper == null) {
            throw new RuntimeException("试卷不存在");
        }

        List<AnswerRecord> answerRecords = new ArrayList<>();
        double totalScore = 0;

        List<PaperQuestion> paperQuestions = paper.getPaperQuestions();
        if (paperQuestions == null || paperQuestions.isEmpty()) {
            throw new RuntimeException("试卷没有题目");
        }

        for (PaperQuestion pq : paperQuestions) {
            if (pq == null || pq.getQuestionId() == null) continue;
            
            Question question = questionDAO.findById(pq.getQuestionId());
            if (question == null) continue;

            AnswerRecord ar = new AnswerRecord();
            ar.setExamRecordId(examRecordId);
            ar.setQuestionId(question.getId());
            ar.setCorrectAnswer(question.getAnswer());

            String studentAnswer = answers.get(question.getId());
            ar.setStudentAnswer(studentAnswer != null ? studentAnswer : "");

            boolean isCorrect = checkAnswer(question.getType(), studentAnswer, question.getAnswer());
            ar.setIsCorrect(isCorrect);

            double questionScore = pq.getQuestionScore() != null ? pq.getQuestionScore() : 0;
            double score = isCorrect ? questionScore : 0;
            ar.setScore(score);
            totalScore += score;

            answerRecords.add(ar);
        }

        answerRecordDAO.saveAll(answerRecords);

        examRecord.setSubmitTime(new Date());
        examRecord.setScore(totalScore);
        examRecord.setStatus("done");
        examRecordDAO.update(examRecord);
    }

    private boolean checkAnswer(Integer type, String studentAnswer, String correctAnswer) {
        if (studentAnswer == null || studentAnswer.trim().isEmpty()) {
            return false;
        }
        
        studentAnswer = studentAnswer.trim();
        correctAnswer = correctAnswer.trim();

        if (type == 1 || type == 3) {
            return studentAnswer.equalsIgnoreCase(correctAnswer);
        } else if (type == 2) {
            String[] studentChars = studentAnswer.split("");
            String[] correctChars = correctAnswer.split("");
            java.util.Arrays.sort(studentChars);
            java.util.Arrays.sort(correctChars);
            return java.util.Arrays.equals(studentChars, correctChars);
        } else if (type == 4) {
            return studentAnswer.equals(correctAnswer);
        }
        return false;
    }

    @Override
    public ExamRecord getExamRecordById(Long id) {
        return examRecordDAO.findById(id);
    }

    @Override
    public List<ExamRecord> getExamRecordsByStudent(Long studentId) {
        return examRecordDAO.findByStudentId(studentId);
    }

    @Override
    public List<ExamRecord> getExamRecordsByPaper(Long paperId) {
        return examRecordDAO.findByPaperId(paperId);
    }
}