package com.exam.action;

import com.exam.entity.ExamRecord;
import com.exam.entity.Paper;
import com.exam.entity.PaperQuestion;
import com.exam.entity.User;
import com.exam.service.ExamService;
import com.exam.service.PaperService;
import com.exam.service.impl.ExamServiceImpl;
import com.exam.service.impl.PaperServiceImpl;
import com.opensymphony.xwork2.ActionContext;
import com.opensymphony.xwork2.ActionSupport;

import java.util.*;

public class ExamAction extends ActionSupport {
    private ExamService examService = new ExamServiceImpl();
    private PaperService paperService = new PaperServiceImpl();
    
    private Long paperId;
    private ExamRecord examRecord;
    private Paper paper;
    private List<Paper> papers;
    private String message;
    
    private Map<Long, String> answers = new HashMap<>();
    private String[] questionIds;
    private String[] userAnswers;

    public String list() {
        Map<String, Object> session = ActionContext.getContext().getSession();
        User user = (User) session.get("user");
        papers = paperService.getAvailableExams(user.getId());
        return SUCCESS;
    }

    public String start() {
        Map<String, Object> session = ActionContext.getContext().getSession();
        User user = (User) session.get("user");
        
        if (user == null) {
            message = "用户未登录，请先登录";
            return ERROR;
        }
        
        if (paperId == null) {
            message = "试卷ID不能为空";
            return ERROR;
        }
        
        try {
            examRecord = examService.startExam(user.getId(), paperId);
            
            if (examRecord == null) {
                message = "创建考试记录失败";
                return ERROR;
            }
            
            paper = paperService.getPaperById(paperId);
            
            if (paper == null) {
                message = "试卷不存在";
                return ERROR;
            }
            
            if (paper.getPaperQuestions() == null || paper.getPaperQuestions().isEmpty()) {
                message = "试卷中没有题目";
                return ERROR;
            }
            
            session.put("examRecordId", examRecord.getId());
            session.put("examStartTime", System.currentTimeMillis());
            session.put("examDuration", (paper.getDuration() != null ? paper.getDuration() : 30) * 60 * 1000);
            
        } catch (RuntimeException e) {
            message = e.getMessage();
            return ERROR;
        } catch (Exception e) {
            message = "系统错误：" + e.getMessage();
            e.printStackTrace();
            return ERROR;
        }
        return SUCCESS;
    }

    public String submit() {
        Map<String, Object> session = ActionContext.getContext().getSession();
        Long examRecordId = (Long) session.get("examRecordId");
        
        if (questionIds != null && userAnswers != null) {
            for (int i = 0; i < questionIds.length; i++) {
                answers.put(Long.parseLong(questionIds[i]), userAnswers[i]);
            }
        }
        
        examService.submitExam(examRecordId, answers);
        
        session.remove("examRecordId");
        session.remove("examStartTime");
        session.remove("examDuration");
        
        return SUCCESS;
    }

    public Long getPaperId() {
        return paperId;
    }

    public void setPaperId(Long paperId) {
        this.paperId = paperId;
    }

    public ExamRecord getExamRecord() {
        return examRecord;
    }

    public void setExamRecord(ExamRecord examRecord) {
        this.examRecord = examRecord;
    }

    public Paper getPaper() {
        return paper;
    }

    public void setPaper(Paper paper) {
        this.paper = paper;
    }

    public List<Paper> getPapers() {
        return papers;
    }

    public void setPapers(List<Paper> papers) {
        this.papers = papers;
    }

    public String getMessage() {
        return message;
    }

    public void setMessage(String message) {
        this.message = message;
    }

    public Map<Long, String> getAnswers() {
        return answers;
    }

    public void setAnswers(Map<Long, String> answers) {
        this.answers = answers;
    }

    public String[] getQuestionIds() {
        return questionIds;
    }

    public void setQuestionIds(String[] questionIds) {
        this.questionIds = questionIds;
    }

    public String[] getUserAnswers() {
        return userAnswers;
    }

    public void setUserAnswers(String[] userAnswers) {
        this.userAnswers = userAnswers;
    }
}