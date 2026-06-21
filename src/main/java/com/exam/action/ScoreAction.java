package com.exam.action;

import com.exam.entity.ExamRecord;
import com.exam.entity.User;
import com.exam.service.ScoreService;
import com.exam.service.impl.ScoreServiceImpl;
import com.opensymphony.xwork2.ActionContext;
import com.opensymphony.xwork2.ActionSupport;

import java.util.List;
import java.util.Map;

public class ScoreAction extends ActionSupport {
    private ScoreService scoreService = new ScoreServiceImpl();
    
    private List<ExamRecord> scores;
    private ExamRecord scoreDetail;
    private Map<String, Object> statistics;
    private Long examRecordId;
    private Long paperId;

    public String list() {
        Map<String, Object> session = ActionContext.getContext().getSession();
        User user = (User) session.get("user");
        scores = scoreService.getStudentScores(user.getId());
        return SUCCESS;
    }

    public String detail() {
        scoreDetail = scoreService.getScoreDetail(examRecordId);
        return SUCCESS;
    }

    public String statistics() {
        statistics = scoreService.getStatistics(paperId);
        return SUCCESS;
    }

    public String teacherList() {
        scores = scoreService.getAllScores();
        return SUCCESS;
    }

    public List<ExamRecord> getScores() {
        return scores;
    }

    public void setScores(List<ExamRecord> scores) {
        this.scores = scores;
    }

    public ExamRecord getScoreDetail() {
        return scoreDetail;
    }

    public void setScoreDetail(ExamRecord scoreDetail) {
        this.scoreDetail = scoreDetail;
    }

    public Map<String, Object> getStatistics() {
        return statistics;
    }

    public void setStatistics(Map<String, Object> statistics) {
        this.statistics = statistics;
    }

    public Long getExamRecordId() {
        return examRecordId;
    }

    public void setExamRecordId(Long examRecordId) {
        this.examRecordId = examRecordId;
    }

    public Long getPaperId() {
        return paperId;
    }

    public void setPaperId(Long paperId) {
        this.paperId = paperId;
    }
}