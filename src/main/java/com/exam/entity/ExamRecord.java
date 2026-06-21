package com.exam.entity;

import java.util.Date;
import java.util.List;

public class ExamRecord {
    private Long id;
    private Long studentId;
    private Long paperId;
    private Date startTime;
    private Date submitTime;
    private Double score;
    private String status;
    private List<AnswerRecord> answerRecords;
    private Paper paper;

    public ExamRecord() {}

    public Long getId() {
        return id;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public Long getStudentId() {
        return studentId;
    }

    public void setStudentId(Long studentId) {
        this.studentId = studentId;
    }

    public Long getPaperId() {
        return paperId;
    }

    public void setPaperId(Long paperId) {
        this.paperId = paperId;
    }

    public Date getStartTime() {
        return startTime;
    }

    public void setStartTime(Date startTime) {
        this.startTime = startTime;
    }

    public Date getSubmitTime() {
        return submitTime;
    }

    public void setSubmitTime(Date submitTime) {
        this.submitTime = submitTime;
    }

    public Double getScore() {
        return score;
    }

    public void setScore(Double score) {
        this.score = score;
    }

    public String getStatus() {
        return status;
    }

    public void setStatus(String status) {
        this.status = status;
    }

    public List<AnswerRecord> getAnswerRecords() {
        return answerRecords;
    }

    public void setAnswerRecords(List<AnswerRecord> answerRecords) {
        this.answerRecords = answerRecords;
    }

    public Paper getPaper() {
        return paper;
    }

    public void setPaper(Paper paper) {
        this.paper = paper;
    }

    public String getStatusName() {
        if ("doing".equals(status)) {
            return "进行中";
        } else if ("done".equals(status)) {
            return "已完成";
        }
        return status;
    }
}