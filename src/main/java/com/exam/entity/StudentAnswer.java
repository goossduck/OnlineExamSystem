// package com.exam.entity;

// import javax.persistence.*;
// import java.io.Serializable;

// @Entity
// @Table(name = "student_answer", indexes = {
//         @Index(name = "idx_sa_exam", columnList = "exam_id"),
//         @Index(name = "idx_sa_student", columnList = "student_id"),
//         @Index(name = "idx_sa_question", columnList = "question_id")
// })
// public class StudentAnswer implements Serializable {

//     @Id
//     @GeneratedValue(strategy = GenerationType.IDENTITY)
//     private Long id;

//     @ManyToOne(fetch = FetchType.LAZY)
//     @JoinColumn(name = "exam_id", nullable = false)
//     private Exam exam;

//     @ManyToOne(fetch = FetchType.LAZY)
//     @JoinColumn(name = "student_id", nullable = false)
//     private User student;

//     @ManyToOne(fetch = FetchType.LAZY)
//     @JoinColumn(name = "question_id", nullable = false)
//     private Question question;

//     @Column(length = 1000)
//     private String answer;

//     @Column(nullable = false)
//     private Integer score = 0;

//     @Column(nullable = false)
//     private Boolean isCorrect = false;

//     @Column(name = "answered_time")
//     private java.sql.Timestamp answeredTime;

//     public StudentAnswer() {
//     }

//     public Long getId() {
//         return id;
//     }

//     public void setId(Long id) {
//         this.id = id;
//     }

//     public Exam getExam() {
//         return exam;
//     }

//     public void setExam(Exam exam) {
//         this.exam = exam;
//     }

//     public User getStudent() {
//         return student;
//     }

//     public void setStudent(User student) {
//         this.student = student;
//     }

//     public Question getQuestion() {
//         return question;
//     }

//     public void setQuestion(Question question) {
//         this.question = question;
//     }

//     public String getAnswer() {
//         return answer;
//     }

//     public void setAnswer(String answer) {
//         this.answer = answer;
//     }

//     public Integer getScore() {
//         return score;
//     }

//     public void setScore(Integer score) {
//         this.score = score;
//     }

//     public Boolean getIsCorrect() {
//         return isCorrect;
//     }

//     public void setIsCorrect(Boolean isCorrect) {
//         this.isCorrect = isCorrect;
//     }

//     public java.sql.Timestamp getAnsweredTime() {
//         return answeredTime;
//     }

//     public void setAnsweredTime(java.sql.Timestamp answeredTime) {
//         this.answeredTime = answeredTime;
//     }
// }

package com.exam.entity;

import javax.persistence.*;

import java.io.Serializable;

@Entity
@Table(name = "student_answer", indexes = {
        @Index(name = "idx_sa_exam", columnList = "exam_id"),
        @Index(name = "idx_sa_student", columnList = "student_id"),
        @Index(name = "idx_sa_question", columnList = "question_id")
})
public class StudentAnswer implements Serializable {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "exam_id", nullable = false)
    private Exam exam;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "student_id", nullable = false)
    private User student;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "question_id", nullable = false)
    private Question question;

    @Column(length = 1000)
    private String answer;

    @Column(nullable = false)
    private Integer score = 0;

    @Column(nullable = false)
    private Boolean isCorrect = false;

    @Column(name = "answered_time")
    private java.sql.Timestamp answeredTime;

    // --- 新增的 question_type 字段 ---
    
    /**
     * 题目类型 (例如: 1=单选, 2=多选, 3=判断)
     * 对应数据库字段: question_type
     */
    @Column(name = "question_type", nullable = false)
    private Integer questionType;

    // --- 构造方法 ---

    public StudentAnswer() {
    }

    // --- Getter 和 Setter 方法 ---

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

    public Question getQuestion() {
        return question;
    }

    public void setQuestion(Question question) {
        this.question = question;
    }

    public String getAnswer() {
        return answer;
    }

    public void setAnswer(String answer) {
        this.answer = answer;
    }

    public Integer getScore() {
        return score;
    }

    public void setScore(Integer score) {
        this.score = score;
    }

    public Boolean getIsCorrect() {
        return isCorrect;
    }

    public void setIsCorrect(Boolean isCorrect) {
        this.isCorrect = isCorrect;
    }

    public java.sql.Timestamp getAnsweredTime() {
        return answeredTime;
    }

    public void setAnsweredTime(java.sql.Timestamp answeredTime) {
        this.answeredTime = answeredTime;
    }

    // --- 新增的 Getter 和 Setter ---

    public Integer getQuestionType() {
        return questionType;
    }

    public void setQuestionType(Integer questionType) {
        this.questionType = questionType;
    }
}