package com.exam.action;

import com.exam.entity.Paper;
import com.exam.entity.Question;
import com.exam.entity.User;
import com.exam.service.PaperService;
import com.exam.service.QuestionService;
import com.exam.service.impl.PaperServiceImpl;
import com.exam.service.impl.QuestionServiceImpl;
import com.exam.util.DateUtil;
import com.opensymphony.xwork2.ActionContext;
import com.opensymphony.xwork2.ActionSupport;

import java.text.ParseException;
import java.util.ArrayList;
import java.util.Date;
import java.util.List;
import java.util.Map;

public class PaperAction extends ActionSupport {
    private PaperService paperService = new PaperServiceImpl();
    private QuestionService questionService = new QuestionServiceImpl();
    
    private Paper paper;
    private List<Paper> papers;
    private List<Question> questions;
    private String message;
    
    private String paperName;
    private Integer duration;
    private String startTimeStr;
    private String endTimeStr;
    
    private Integer singleCount;
    private Integer multiCount;
    private Integer judgeCount;
    private Integer fillCount;
    
    private List<Long> selectedQuestions;

    public String list() {
        papers = paperService.getAllPapers();
        return SUCCESS;
    }

    public String create() {
        return SUCCESS;
    }

    public String save() {
        Map<String, Object> session = ActionContext.getContext().getSession();
        User user = (User) session.get("user");
        
        try {
            paper.setStartTime(DateUtil.parseDateTimeLocal(startTimeStr));
            paper.setEndTime(DateUtil.parseDateTimeLocal(endTimeStr));
            paper.setCreateUser(user.getId());
            paper.setCreateTime(new Date());
            paperService.createPaper(paper);
        } catch (ParseException e) {
            message = "日期格式错误，请使用正确的日期时间格式";
            return ERROR;
        } catch (IllegalArgumentException e) {
            message = e.getMessage();
            return ERROR;
        }
        return SUCCESS;
    }

    public String random() {
        return SUCCESS;
    }
    
    /**
     * 手动组卷页面
     */
    public String manual() {
        questions = questionService.getAllQuestions();
        return SUCCESS;
    }
    
    /**
     * 保存手动组卷
     */
    public String saveManual() {
        Map<String, Object> session = ActionContext.getContext().getSession();
        User user = (User) session.get("user");
        
        // 用户验证
        if (user == null) {
            message = "用户未登录";
            return ERROR;
        }
        
        // 参数验证
        if (paperName == null || paperName.trim().isEmpty()) {
            message = "试卷名称不能为空";
            return ERROR;
        }
        
        if (duration == null || duration <= 0) {
            message = "考试时长必须大于0";
            return ERROR;
        }
        
        // 至少选择一道题目
        if (selectedQuestions == null || selectedQuestions.isEmpty()) {
            message = "请至少选择一道题目";
            return ERROR;
        }
        
        try {
            Date startTime = null;
            Date endTime = null;
            
            if (startTimeStr != null && !startTimeStr.trim().isEmpty()) {
                startTime = DateUtil.parseDateTimeLocal(startTimeStr);
            }
            
            if (endTimeStr != null && !endTimeStr.trim().isEmpty()) {
                endTime = DateUtil.parseDateTimeLocal(endTimeStr);
            }
            
            // 调用服务创建手动组卷
            paperService.createManualPaper(paperName, selectedQuestions, duration, startTime, endTime, user.getId());
            
            // 设置成功消息
            session.put("successMessage", "试卷生成成功！");
            
        } catch (ParseException e) {
            message = "日期格式错误，请使用正确的日期时间格式";
            return ERROR;
        } catch (IllegalArgumentException e) {
            message = e.getMessage();
            return ERROR;
        } catch (Exception e) {
            message = "试卷生成失败: " + e.getMessage();
            e.printStackTrace();
            return ERROR;
        }
        return SUCCESS;
    }
    
    /**
     * 随机组卷生成
     */
    public String generateRandom() {
        Map<String, Object> session = ActionContext.getContext().getSession();
        User user = (User) session.get("user");
        
        // 用户验证
        if (user == null) {
            message = "用户未登录";
            return ERROR;
        }
        
        // 参数验证
        if (paperName == null || paperName.trim().isEmpty()) {
            message = "试卷名称不能为空";
            return ERROR;
        }
        
        if (duration == null || duration <= 0) {
            message = "考试时长必须大于0";
            return ERROR;
        }
        
        if (startTimeStr == null || startTimeStr.trim().isEmpty()) {
            message = "开始时间不能为空";
            return ERROR;
        }
        
        if (endTimeStr == null || endTimeStr.trim().isEmpty()) {
            message = "结束时间不能为空";
            return ERROR;
        }
        
        // 至少选择一种题型
        int totalCount = (singleCount != null ? singleCount : 0) + 
                         (multiCount != null ? multiCount : 0) + 
                         (judgeCount != null ? judgeCount : 0) + 
                         (fillCount != null ? fillCount : 0);
        
        if (totalCount == 0) {
            message = "至少选择一种题型";
            return ERROR;
        }
        
        try {
            Date startTime = DateUtil.parseDateTimeLocal(startTimeStr);
            Date endTime = DateUtil.parseDateTimeLocal(endTimeStr);
            
            // 时间验证
            if (DateUtil.isAfter(startTime, endTime)) {
                message = "开始时间不能晚于结束时间";
                return ERROR;
            }
            
            // 调用服务生成试卷
            paperService.generateRandomPaper(paperName, 
                                            singleCount != null ? singleCount : 0, 
                                            multiCount != null ? multiCount : 0, 
                                            judgeCount != null ? judgeCount : 0, 
                                            fillCount != null ? fillCount : 0, 
                                            duration, startTime, endTime, user.getId());
            
            // 设置成功消息
            session.put("successMessage", "试卷生成成功！");
            
        } catch (ParseException e) {
            message = "日期格式错误，请使用正确的日期时间格式 (如: 2024-01-15 09:00:00)";
            return ERROR;
        } catch (IllegalArgumentException e) {
            message = e.getMessage();
            return ERROR;
        } catch (Exception e) {
            message = "试卷生成失败: " + e.getMessage();
            e.printStackTrace();
            return ERROR;
        }
        return SUCCESS;
    }

    public String publish() {
        paper = paperService.getPaperById(paper.getId());
        return SUCCESS;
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

    public String getPaperName() {
        return paperName;
    }

    public void setPaperName(String paperName) {
        this.paperName = paperName;
    }

    public Integer getDuration() {
        return duration;
    }

    public void setDuration(Integer duration) {
        this.duration = duration;
    }

    public String getStartTimeStr() {
        return startTimeStr;
    }

    public void setStartTimeStr(String startTimeStr) {
        this.startTimeStr = startTimeStr;
    }

    public String getEndTimeStr() {
        return endTimeStr;
    }

    public void setEndTimeStr(String endTimeStr) {
        this.endTimeStr = endTimeStr;
    }

    public Integer getSingleCount() {
        return singleCount;
    }

    public void setSingleCount(Integer singleCount) {
        this.singleCount = singleCount;
    }

    public Integer getMultiCount() {
        return multiCount;
    }

    public void setMultiCount(Integer multiCount) {
        this.multiCount = multiCount;
    }

    public Integer getJudgeCount() {
        return judgeCount;
    }

    public void setJudgeCount(Integer judgeCount) {
        this.judgeCount = judgeCount;
    }

    public Integer getFillCount() {
        return fillCount;
    }

    public void setFillCount(Integer fillCount) {
        this.fillCount = fillCount;
    }

    public List<Long> getSelectedQuestions() {
        return selectedQuestions;
    }

    public void setSelectedQuestions(List<Long> selectedQuestions) {
        this.selectedQuestions = selectedQuestions;
    }
}