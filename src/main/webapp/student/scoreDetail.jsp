<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="s" uri="/struts-tags" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>答题详情</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 0;
            padding: 20px;
            background-color: #f4f4f4;
        }
        .header {
            background-color: #4CAF50;
            color: white;
            padding: 20px;
            border-radius: 8px;
            margin-bottom: 20px;
        }
        .header h2 {
            margin: 0;
        }
        .score-info {
            margin-top: 10px;
            font-size: 18px;
        }
        .score-value {
            font-size: 36px;
            font-weight: bold;
            color: #FFD700;
        }
        .questions-container {
            background-color: white;
            padding: 20px;
            border-radius: 8px;
            box-shadow: 0 0 10px rgba(0,0,0,0.1);
        }
        .question {
            margin-bottom: 25px;
            padding-bottom: 20px;
            border-bottom: 1px solid #eee;
        }
        .question:last-child {
            border-bottom: none;
            margin-bottom: 0;
            padding-bottom: 0;
        }
        .question-header {
            display: flex;
            justify-content: space-between;
            margin-bottom: 10px;
        }
        .question-number {
            font-weight: bold;
            color: #4CAF50;
        }
        .question-result {
            padding: 5px 10px;
            border-radius: 4px;
            font-size: 12px;
        }
        .question-result.correct {
            background-color: #d4edda;
            color: #155724;
        }
        .question-result.wrong {
            background-color: #f8d7da;
            color: #721c24;
        }
        .question-content {
            margin-bottom: 15px;
            line-height: 1.6;
        }
        .answer-section {
            margin-top: 15px;
        }
        .answer-label {
            font-weight: bold;
            margin-bottom: 5px;
        }
        .answer-content {
            padding: 10px;
            background-color: #f8f9fa;
            border-radius: 4px;
            margin-bottom: 10px;
        }
        .btn {
            padding: 10px 20px;
            background-color: #4CAF50;
            color: white;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            text-decoration: none;
            display: inline-block;
            margin-top: 20px;
        }
        .btn:hover {
            background-color: #45a049;
        }
    </style>
</head>
<body>
    <div style="background-color: #333; padding: 15px 20px; margin: 0;">
        <div style="max-width: 1200px; margin: 0 auto; display: flex; justify-content: space-between; align-items: center;">
            <div style="color: white; font-size: 18px; font-weight: bold;">在线考试系统 - 学生端</div>
            <div>
                <a href="/exam/list" style="color: white; text-decoration: none; margin-right: 20px; padding: 5px 10px; border-radius: 4px;">考试列表</a>
                <a href="/score/list" style="color: white; text-decoration: none; margin-right: 20px; padding: 5px 10px; background-color: #4CAF50; border-radius: 4px;">成绩查询</a>
                <a href="/user/viewProfile" style="color: white; text-decoration: none; margin-right: 20px; padding: 5px 10px; border-radius: 4px;">个人信息</a>
                <a href="/user/logout" style="color: white; text-decoration: none; padding: 5px 10px; border-radius: 4px;">退出登录</a>
            </div>
        </div>
    </div>
    <div class="header">
        <h2>${scoreDetail.paper.paperName}</h2>
        <div class="score-info">
            您的成绩：<span class="score-value">${scoreDetail.score}</span> / ${scoreDetail.paper.totalScore}
        </div>
    </div>
    
    <div class="questions-container">
        <s:iterator value="scoreDetail.answerRecords" status="stat">
            <div class="question">
                <div class="question-header">
                    <span class="question-number">第 ${stat.index + 1} 题</span>
                    <span class="question-result ${isCorrect ? 'correct' : 'wrong'}">${isCorrectName}</span>
                </div>
                <div class="question-content">${question.title}</div>
                
                <div class="answer-section">
                    <div class="answer-label">您的答案：</div>
                    <div class="answer-content">${studentAnswer != null ? studentAnswer : '未作答'}</div>
                    
                    <div class="answer-label">正确答案：</div>
                    <div class="answer-content">${correctAnswer}</div>
                    
                    <div class="answer-label">得分：</div>
                    <div class="answer-content">${score} 分</div>
                </div>
            </div>
        </s:iterator>
    </div>
    
    <a href="/score/list" class="btn">返回成绩列表</a>
</body>
</html>