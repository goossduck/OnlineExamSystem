package com.exam.entity;

import javax.persistence.*;
import java.io.Serializable;

@Entity
@Table(name = "exam", indexes = {
        @Index(name = "idx_exam_paper", columnList = "paper_id"),
        @Index(name = "idx_exam_status", columnList = "status"),
        @Index(name = "idx_exam_start_time", columnList = "start_time")
})
public class Exam implements Serializable {

    public static final String STATUS_NOT_STARTED = "not_started";
    public static final String STATUS_ONGOING = "ongoing";
    public static final String STATUS_FINISHED = "finished";

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(nullable = false, length = 200)
    private String title;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "paper_id", nullable = false)
    private Paper paper;

    @Column(name = "start_time", nullable = false)
    private java.sql.Timestamp startTime;

    @Column(name = "end_time")
    private java.sql.Timestamp endTime;

    @Column(nullable = false)
    private Integer duration;

    @Column(length = 50)
    private String status = STATUS_NOT_STARTED;

    @Column(length = 200)
    private String className;

    @Column(length = 500)
    private String studentIds;

    @Column(nullable = false)
    private Integer maxAttempts = 1;

    @Column(length = 500)
    private String remarks;

    @Column(name = "created_by")
    private Long createdBy;

    @Column(name = "created_time")
    private java.sql.Timestamp createdTime;

    public Exam() {
    }

    public Long getId() {
        return id;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public String getTitle() {
        return title;
    }

    public void setTitle(String title) {
        this.title = title;
    }

    public Paper getPaper() {
        return paper;
    }

    public void setPaper(Paper paper) {
        this.paper = paper;
    }

    public java.sql.Timestamp getStartTime() {
        return startTime;
    }

    public void setStartTime(java.sql.Timestamp startTime) {
        this.startTime = startTime;
    }

    public java.sql.Timestamp getEndTime() {
        return endTime;
    }

    public void setEndTime(java.sql.Timestamp endTime) {
        this.endTime = endTime;
    }

    public Integer getDuration() {
        return duration;
    }

    public void setDuration(Integer duration) {
        this.duration = duration;
    }

    public String getStatus() {
        return status;
    }

    public void setStatus(String status) {
        this.status = status;
    }

    public String getClassName() {
        return className;
    }

    public void setClassName(String className) {
        this.className = className;
    }

    public String getStudentIds() {
        return studentIds;
    }

    public void setStudentIds(String studentIds) {
        this.studentIds = studentIds;
    }

    public Integer getMaxAttempts() {
        return maxAttempts;
    }

    public void setMaxAttempts(Integer maxAttempts) {
        this.maxAttempts = maxAttempts;
    }

    public String getRemarks() {
        return remarks;
    }

    public void setRemarks(String remarks) {
        this.remarks = remarks;
    }

    public Long getCreatedBy() {
        return createdBy;
    }

    public void setCreatedBy(Long createdBy) {
        this.createdBy = createdBy;
    }

    public java.sql.Timestamp getCreatedTime() {
        return createdTime;
    }

    public void setCreatedTime(java.sql.Timestamp createdTime) {
        this.createdTime = createdTime;
    }

    public boolean canStart() {
        java.sql.Timestamp now = new java.sql.Timestamp(System.currentTimeMillis());
        return STATUS_NOT_STARTED.equals(status) && now.after(startTime);
    }

    public boolean isOngoing() {
        return STATUS_ONGOING.equals(status);
    }

    public boolean isFinished() {
        return STATUS_FINISHED.equals(status);
    }
}