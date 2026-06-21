package com.exam.test;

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
import com.exam.service.impl.ExamServiceImpl;

import java.util.*;

/**
 * 自动评分测试类
 * 模拟学生在线答题并自动交卷，测试自动评分逻辑
 */
public class AutoScoringTest {

    private static QuestionDAO questionDAO = new QuestionDAOImpl();
    private static PaperDAO paperDAO = new PaperDAOImpl();
    private static ExamRecordDAO examRecordDAO = new ExamRecordDAOImpl();
    private static AnswerRecordDAO answerRecordDAO = new AnswerRecordDAOImpl();
    private static ExamService examService = new ExamServiceImpl();

    public static void main(String[] args) {
        System.out.println("========================================");
        System.out.println("    自动评分逻辑测试");
        System.out.println("========================================\n");

        // Step 1: 创建测试试卷
        System.out.println("【Step 1】创建测试试卷...");
        Paper testPaper = createTestPaper();
        System.out.println("试卷创建成功！试卷ID: " + testPaper.getId());
        System.out.println("试卷名称: " + testPaper.getPaperName());
        System.out.println("总分: " + testPaper.getTotalScore() + " 分\n");

        // Step 2: 显示试卷题目
        System.out.println("【Step 2】试卷题目列表:");
        displayPaperQuestions(testPaper);

        // Step 3: 模拟学生答题 - 全部正确
        System.out.println("\n【Step 3】模拟学生答题 - 全部正确:");
        simulateExam(testPaper, "student_correct", true);

        // Step 4: 模拟学生答题 - 全部错误
        System.out.println("\n【Step 4】模拟学生答题 - 全部错误:");
        simulateExam(testPaper, "student_wrong", false);

        // Step 5: 模拟学生答题 - 部分正确
        System.out.println("\n【Step 5】模拟学生答题 - 部分正确:");
        simulatePartialExam(testPaper, "student_partial");

        // Step 6: 验证评分结果
        System.out.println("\n【Step 6】评分结果验证:");
        verifyScoringResults(testPaper);

        System.out.println("\n========================================");
        System.out.println("    测试完成！");
        System.out.println("========================================");
    }

    /**
     * 创建测试试卷
     */
    private static Paper createTestPaper() {
        // 先创建测试题目
        List<Question> questions = new ArrayList<>();

        // 单选题 (type=1)
        Question q1 = createQuestion(
            "Java中用于定义类的关键字是？",
            1, // 单选
            "class", "function", "method", "define",
            "A", // 正确答案
            "Java", "基础语法", "easy", 10.0
        );

        Question q2 = createQuestion(
            "MySQL默认端口是？",
            1,
            "3306", "8080", "80", "3000",
            "A",
            "数据库", "MySQL基础", "easy", 10.0
        );

        // 多选题 (type=2)
        Question q3 = createQuestion(
            "以下哪些是Java的基本数据类型？",
            2, // 多选
            "int", "String", "boolean", "double",
            "ACD", // 正确答案 (A、C、D)
            "Java", "数据类型", "medium", 15.0
        );

        Question q4 = createQuestion(
            "以下哪些是关系型数据库？",
            2,
            "MySQL", "MongoDB", "Oracle", "Redis",
            "AC",
            "数据库", "数据库类型", "medium", 15.0
        );

        // 判断题 (type=3)
        Question q5 = createQuestion(
            "Java是一种面向对象的编程语言。",
            3, // 判断
            "正确", "错误", null, null,
            "A", // 正确答案 (正确)
            "Java", "概述", "easy", 10.0
        );

        Question q6 = createQuestion(
            "HTTP协议是无状态的。",
            3,
            "正确", "错误", null, null,
            "A",
            "网络", "HTTP协议", "easy", 10.0
        );

        // 填空题 (type=4)
        Question q7 = createQuestion(
            "Java的主方法名是______。",
            4, // 填空
            null, null, null, null,
            "main",
            "Java", "基础语法", "easy", 15.0
        );

        Question q8 = createQuestion(
            "SQL中用于查询的关键字是______。",
            4,
            null, null, null, null,
            "SELECT",
            "数据库", "SQL基础", "easy", 15.0
        );

        questions.add(q1);
        questions.add(q2);
        questions.add(q3);
        questions.add(q4);
        questions.add(q5);
        questions.add(q6);
        questions.add(q7);
        questions.add(q8);

        // 保存题目
        for (Question q : questions) {
            questionDAO.save(q);
        }

        // 创建试卷
        Paper paper = new Paper();
        paper.setPaperName("自动评分测试试卷");
        paper.setDuration(60);
        paper.setStartTime(new Date());
        paper.setEndTime(new Date(System.currentTimeMillis() + 3600000));
        paper.setCreateUser(1L);
        paper.setCreateTime(new Date());

        // 计算总分
        double totalScore = 0;
        for (Question q : questions) {
            totalScore += q.getScore();
        }
        paper.setTotalScore(totalScore);

        // 先保存试卷获取ID
        paperDAO.save(paper);

        // 创建试卷题目关联并设置paperId
        List<PaperQuestion> paperQuestions = new ArrayList<>();
        int order = 1;

        for (Question q : questions) {
            PaperQuestion pq = new PaperQuestion();
            pq.setPaperId(paper.getId());  // 设置paperId
            pq.setQuestionId(q.getId());
            pq.setQuestionScore(q.getScore());
            pq.setQuestionOrder(order++);
            paperQuestions.add(pq);
            
            // 保存PaperQuestion
            paperDAO.savePaperQuestion(pq);
        }

        paper.setPaperQuestions(paperQuestions);

        return paper;
    }

    /**
     * 创建题目
     */
    private static Question createQuestion(String title, int type,
            String optionA, String optionB, String optionC, String optionD,
            String answer, String subject, String knowledge,
            String difficulty, double score) {
        Question q = new Question();
        q.setTitle(title);
        q.setType(type);
        q.setOptionA(optionA);
        q.setOptionB(optionB);
        q.setOptionC(optionC);
        q.setOptionD(optionD);
        q.setAnswer(answer);
        q.setSubject(subject);
        q.setKnowledge(knowledge);
        q.setDifficulty(difficulty);
        q.setScore(score);
        q.setCreateTime(new Date());
        return q;
    }

    /**
     * 显示试卷题目
     */
    private static void displayPaperQuestions(Paper paper) {
        List<PaperQuestion> pqs = paper.getPaperQuestions();
        for (PaperQuestion pq : pqs) {
            Question q = questionDAO.findById(pq.getQuestionId());
            System.out.println("题目" + pq.getQuestionOrder() + ": " + q.getTitle());
            System.out.println("  类型: " + getTypeName(q.getType()));
            System.out.println("  分值: " + pq.getQuestionScore() + " 分");
            System.out.println("  正确答案: " + q.getAnswer());
            if (q.getOptionA() != null) {
                System.out.println("  选项A: " + q.getOptionA());
                if (q.getOptionB() != null) System.out.println("  选项B: " + q.getOptionB());
                if (q.getOptionC() != null) System.out.println("  选项C: " + q.getOptionC());
                if (q.getOptionD() != null) System.out.println("  选项D: " + q.getOptionD());
            }
            System.out.println();
        }
    }

    /**
     * 获取题型名称
     */
    private static String getTypeName(int type) {
        switch (type) {
            case 1: return "单选题";
            case 2: return "多选题";
            case 3: return "判断题";
            case 4: return "填空题";
            default: return "未知";
        }
    }

    /**
     * 模拟考试 - 全部正确或全部错误
     */
    private static void simulateExam(Paper paper, String studentName, boolean allCorrect) {
        // 创建考试记录
        ExamRecord record = new ExamRecord();
        record.setStudentId(getStudentIdByName(studentName));
        record.setPaperId(paper.getId());
        record.setStartTime(new Date());
        record.setStatus("doing");
        examRecordDAO.save(record);

        // 构建答案
        Map<Long, String> answers = new HashMap<>();
        List<PaperQuestion> pqs = paper.getPaperQuestions();

        System.out.println("学生答案:");
        for (PaperQuestion pq : pqs) {
            Question q = questionDAO.findById(pq.getQuestionId());
            String answer;

            if (allCorrect) {
                // 全部正确 - 使用正确答案
                answer = q.getAnswer();
            } else {
                // 全部错误 - 使用错误答案
                answer = getWrongAnswer(q);
            }

            answers.put(q.getId(), answer);
            System.out.println("  题目" + pq.getQuestionOrder() + ": " + answer + " (期望: " + (allCorrect ? "正确" : "错误") + ")");
        }

        // 提交考试
        examService.submitExam(record.getId(), answers);

        // 显示结果
        ExamRecord submitted = examRecordDAO.findById(record.getId());
        System.out.println("\n评分结果:");
        System.out.println("  得分: " + submitted.getScore() + " / " + paper.getTotalScore());
        System.out.println("  状态: " + submitted.getStatus());
        System.out.println("  提交时间: " + submitted.getSubmitTime());

        // 显示每题得分
        List<AnswerRecord> ars = answerRecordDAO.findByExamRecordId(record.getId());
        System.out.println("\n每题得分详情:");
        for (AnswerRecord ar : ars) {
            Question q = questionDAO.findById(ar.getQuestionId());
            PaperQuestion pq = findPaperQuestion(pqs, q.getId());
            System.out.println("  题目" + pq.getQuestionOrder() + ": " + 
                "学生答案=" + ar.getStudentAnswer() + ", " +
                "正确答案=" + ar.getCorrectAnswer() + ", " +
                "是否正确=" + (ar.getIsCorrect() ? "正确" : "错误") + ", " +
                "得分=" + ar.getScore());
        }
    }

    /**
     * 模拟考试 - 部分正确
     */
    private static void simulatePartialExam(Paper paper, String studentName) {
        // 创建考试记录
        ExamRecord record = new ExamRecord();
        record.setStudentId(getStudentIdByName(studentName));
        record.setPaperId(paper.getId());
        record.setStartTime(new Date());
        record.setStatus("doing");
        examRecordDAO.save(record);

        // 构建答案 - 部分正确
        Map<Long, String> answers = new HashMap<>();
        List<PaperQuestion> pqs = paper.getPaperQuestions();

        System.out.println("学生答案:");
        int index = 0;
        for (PaperQuestion pq : pqs) {
            Question q = questionDAO.findById(pq.getQuestionId());
            String answer;

            // 前一半题目正确，后一半题目错误
            if (index < pqs.size() / 2) {
                answer = q.getAnswer(); // 正确答案
                System.out.println("  题目" + pq.getQuestionOrder() + ": " + answer + " (期望: 正确)");
            } else {
                answer = getWrongAnswer(q); // 错误答案
                System.out.println("  题目" + pq.getQuestionOrder() + ": " + answer + " (期望: 错误)");
            }

            answers.put(q.getId(), answer);
            index++;
        }

        // 提交考试
        examService.submitExam(record.getId(), answers);

        // 显示结果
        ExamRecord submitted = examRecordDAO.findById(record.getId());
        System.out.println("\n评分结果:");
        System.out.println("  得分: " + submitted.getScore() + " / " + paper.getTotalScore());

        // 计算期望得分
        double expectedScore = 0;
        for (int i = 0; i < pqs.size() / 2; i++) {
            expectedScore += pqs.get(i).getQuestionScore();
        }
        System.out.println("  期望得分: " + expectedScore);

        // 验证评分是否正确
        if (Math.abs(submitted.getScore() - expectedScore) < 0.01) {
            System.out.println("  评分验证: 正确！");
        } else {
            System.out.println("  评分验证: 错误！实际得分与期望得分不符");
        }
    }

    /**
     * 获取错误答案
     */
    private static String getWrongAnswer(Question q) {
        switch (q.getType()) {
            case 1: // 单选
                // 返回一个错误的选项
                if (!"B".equals(q.getAnswer())) return "B";
                return "C";
            case 2: // 多选
                // 返回一个错误的组合
                return "B";
            case 3: // 判断
                // 返回相反的答案
                if ("A".equals(q.getAnswer())) return "B";
                return "A";
            case 4: // 填空
                // 返回一个错误的答案
                return "wrong_answer";
            default:
                return "X";
        }
    }

    /**
     * 根据名称获取学生ID
     */
    private static Long getStudentIdByName(String name) {
        // 使用数据库中实际存在的学生ID (student用户的ID)
        // 根据数据库初始化数据，student用户的ID为2
        return 2L;
    }

    /**
     * 查找试卷题目
     */
    private static PaperQuestion findPaperQuestion(List<PaperQuestion> pqs, Long questionId) {
        for (PaperQuestion pq : pqs) {
            if (pq.getQuestionId().equals(questionId)) {
                return pq;
            }
        }
        return null;
    }

    /**
     * 验证评分结果
     */
    private static void verifyScoringResults(Paper paper) {
        List<ExamRecord> records = examRecordDAO.findByPaperId(paper.getId());

        System.out.println("试卷ID " + paper.getId() + " 的所有考试记录:");
        System.out.println("--------------------------------------------------");

        for (ExamRecord record : records) {
            System.out.println("学生ID: " + record.getStudentId());
            System.out.println("得分: " + record.getScore() + " / " + paper.getTotalScore());
            System.out.println("状态: " + record.getStatus());
            System.out.println("开始时间: " + record.getStartTime());
            System.out.println("提交时间: " + record.getSubmitTime());

            // 计算正确率
            double percentage = (record.getScore() / paper.getTotalScore()) * 100;
            System.out.println("正确率: " + String.format("%.2f", percentage) + "%");

            // 显示答题详情
            List<AnswerRecord> ars = answerRecordDAO.findByExamRecordId(record.getId());
            int correctCount = 0;
            int wrongCount = 0;
            for (AnswerRecord ar : ars) {
                if (ar.getIsCorrect()) correctCount++;
                else wrongCount++;
            }
            System.out.println("正确题数: " + correctCount + ", 错误题数: " + wrongCount);
            System.out.println("--------------------------------------------------");
        }

        // 统计分析
        if (!records.isEmpty()) {
            double maxScore = 0, minScore = paper.getTotalScore(), avgScore = 0;
            int passCount = 0;

            for (ExamRecord r : records) {
                if (r.getScore() != null) {
                    if (r.getScore() > maxScore) maxScore = r.getScore();
                    if (r.getScore() < minScore) minScore = r.getScore();
                    avgScore += r.getScore();
                    if (r.getScore() >= paper.getTotalScore() * 0.6) passCount++;
                }
            }
            avgScore /= records.size();

            System.out.println("\n统计分析:");
            System.out.println("  最高分: " + maxScore);
            System.out.println("  最低分: " + minScore);
            System.out.println("  平均分: " + String.format("%.2f", avgScore));
            System.out.println("  及格率: " + String.format("%.2f", (passCount * 100.0 / records.size())) + "%");
        }
    }
}