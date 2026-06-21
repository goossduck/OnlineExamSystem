package com.exam.service;

import com.exam.entity.Paper;

import java.util.Date;
import java.util.List;

public interface PaperService {
    void createPaper(Paper paper);
    void updatePaper(Paper paper);
    void deletePaper(Long id);
    Paper getPaperById(Long id);
    List<Paper> getAllPapers();
    List<Paper> getPapersByUser(Long userId);
    List<Paper> getAvailableExams(Long studentId);
    void generateRandomPaper(String paperName, int singleCount, int multiCount, int judgeCount, int fillCount, 
                             Integer duration, Date startTime, Date endTime, Long createUser);
    void publishPaper(Long paperId, Date startTime, Date endTime);
    
    /**
     * 手动组卷创建试卷
     * @param paperName 试卷名称
     * @param questionIds 选中的题目ID列表
     * @param duration 考试时长
     * @param startTime 开始时间
     * @param endTime 结束时间
     * @param createUser 创建用户ID
     */
    void createManualPaper(String paperName, List<Long> questionIds, Integer duration, 
                          Date startTime, Date endTime, Long createUser);
    
    // 统计方法
    long getPaperCount();
    long getPublishedPaperCount();
}