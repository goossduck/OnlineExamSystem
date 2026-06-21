package com.exam.entity;

import javax.persistence.*;
import java.io.Serializable;

@Entity
@Table(name = "score", indexes = {
        @Index(name = "idx_score_exam", columnList = "exam_id"),
        @Index(name = "idx_score_student", columnList = "student_id"),
        @Index(name = "idx_score_total", columnList = "total_score")
})
public class Score implements Serializable {

    public static final String STATUS_PENDING = "pending";
    public static final String STATUS_GRADED = "graded";

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "exam_id", nullable = false)
    private Exam exam;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "student_id", nullable = false)
    private User student;

    @Column(name = "total_score", nullable = false)
    private Integer totalScore = 0;

    @Column(name = "single_score")
    private Integer singleScore = 0;

    @Column(name = "multiple_score")
    private Integer multipleScore = 0;

    @Column(name = "judgment_score")
    private Integer judgmentScore = 0;

    @Column(name = "fill_blank_score")
    private Integer fillBlankScore = 0;

    @Column(name = "correct_count")
    private Integer correctCount = 0;

    @Column(name = "total_count")
    private Integer totalCount = 0;

    @Column(length = 20)
    private String status = STATUS_PENDING;

    @Column(name = "start_time")
    private java.sql.Timestamp startTime;

    @Column(name = "submit_time")
    private java.sql.Timestamp submitTime;

    @Column(name = "attempts")
    private Integer attempts = 1;

    @Column(length = 500)
    private String remarks;

    public Score() {
    }

    public Long getId() {
        return id;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public Exam getExam() {
        return exam;
    }

    public void setExam(Exam exam) {
        this.exam = exam;
    }

    public User getStudent() {
        return student;
    }

    public void setStudent(User student) {
        this.student = student;
    }

    public Integer getTotalScore() {
        return totalScore;
    }

    public void setTotalScore(Integer totalScore) {
        this.totalScore = totalScore;
    }

    public Integer getSingleScore() {
        return singleScore;
    }

    public void setSingleScore(Integer singleScore) {
        this.singleScore = singleScore;
    }

    public Integer getMultipleScore() {
        return multipleScore;
    }

    public void setMultipleScore(Integer multipleScore) {
        this.multipleScore = multipleScore;
    }

    public Integer getJudgmentScore() {
        return judgmentScore;
    }

    public void setJudgmentScore(Integer judgmentScore) {
        this.judgmentScore = judgmentScore;
    }

    public Integer getFillBlankScore() {
        return fillBlankScore;
    }

    public void setFillBlankScore(Integer fillBlankScore) {
        this.fillBlankScore = fillBlankScore;
    }

    public Integer getCorrectCount() {
        return correctCount;
    }

    public void setCorrectCount(Integer correctCount) {
        this.correctCount = correctCount;
    }

    public Integer getTotalCount() {
        return totalCount;
    }

    public void setTotalCount(Integer totalCount) {
        this.totalCount = totalCount;
    }

    public String getStatus() {
        return status;
    }

    public void setStatus(String status) {
        this.status = status;
    }

    public java.sql.Timestamp getStartTime() {
        return startTime;
    }

    public void setStartTime(java.sql.Timestamp startTime) {
        this.startTime = startTime;
    }

    public java.sql.Timestamp getSubmitTime() {
        return submitTime;
    }

    public void setSubmitTime(java.sql.Timestamp submitTime) {
        this.submitTime = submitTime;
    }

    public Integer getAttempts() {
        return attempts;
    }

    public void setAttempts(Integer attempts) {
        this.attempts = attempts;
    }

    public String getRemarks() {
        return remarks;
    }

    public void setRemarks(String remarks) {
        this.remarks = remarks;
    }

    public boolean isGraded() {
        return STATUS_GRADED.equals(status);
    }

    public Double getAccuracy() {
        if (totalCount == null || totalCount == 0) {
            return 0.0;
        }
        return (correctCount * 100.0) / totalCount;
    }
}