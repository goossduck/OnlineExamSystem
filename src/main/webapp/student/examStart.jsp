<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="s" uri="/struts-tags" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>${paper.paperName}</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 0;
            padding: 20px;
            background-color: #f4f4f4;
        }
        .exam-header {
            background-color: #4CAF50;
            color: white;
            padding: 20px;
            border-radius: 8px;
            margin-bottom: 20px;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        .exam-header h2 {
            margin: 0;
        }
        .timer {
            font-size: 24px;
            font-weight: bold;
            background-color: rgba(255,255,255,0.2);
            padding: 10px 20px;
            border-radius: 4px;
        }
        .questions-container {
            background-color: white;
            padding: 20px;
            border-radius: 8px;
            box-shadow: 0 0 10px rgba(0,0,0,0.1);
            margin-bottom: 20px;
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
        .question-score {
            color: #666;
        }
        .question-content {
            margin-bottom: 15px;
            line-height: 1.6;
        }
        .options {
            margin-left: 20px;
        }
        .option {
            margin-bottom: 10px;
        }
        .option label {
            cursor: pointer;
        }
        .option input[type="radio"], .option input[type="checkbox"] {
            margin-right: 10px;
        }
        .fill-input {
            width: 300px;
            padding: 8px;
            border: 1px solid #ddd;
            border-radius: 4px;
        }
        .navigation {
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        .btn {
            padding: 10px 20px;
            background-color: #4CAF50;
            color: white;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            font-size: 16px;
        }
        .btn:hover {
            background-color: #45a049;
        }
        .btn-danger {
            background-color: #f44336;
        }
        .btn-danger:hover {
            background-color: #d32f2f;
        }
        .answer-card {
            background-color: white;
            padding: 20px;
            border-radius: 8px;
            box-shadow: 0 0 10px rgba(0,0,0,0.1);
            margin-bottom: 20px;
        }
        .answer-card h3 {
            margin-top: 0;
            color: #333;
        }
        .answer-grid {
            display: grid;
            grid-template-columns: repeat(10, 1fr);
            gap: 10px;
        }
        .answer-item {
            width: 40px;
            height: 40px;
            display: flex;
            justify-content: center;
            align-items: center;
            background-color: #f0f0f0;
            border-radius: 4px;
            cursor: pointer;
            font-weight: bold;
        }
        .answer-item.answered {
            background-color: #4CAF50;
            color: white;
        }
        .answer-item:hover {
            background-color: #ddd;
        }
    </style>
    <script>
        var remainingTime = ${paper.duration} * 60;
        var timerInterval;
        
        function updateTimer() {
            var minutes = Math.floor(remainingTime / 60);
            var seconds = remainingTime % 60;
            var timerElement = document.getElementById('timer');
            timerElement.innerHTML = (minutes < 10 ? '0' : '') + minutes + ':' + (seconds < 10 ? '0' : '') + seconds;
            
            if (remainingTime <= 0) {
                clearInterval(timerInterval);
                document.getElementById('examForm').submit();
            }
            
            remainingTime--;
        }
        
        window.onbeforeunload = function() {
            return '考试过程中刷新页面可能导致答题数据丢失，确定要离开吗？';
        };
        
        function submitExam() {
            if (confirm('确定要提交试卷吗？提交后将无法修改。')) {
                document.getElementById('examForm').submit();
            }
        }
        
        function goToQuestion(num) {
            document.getElementById('question-' + num).scrollIntoView({behavior: 'smooth'});
        }
        
        document.addEventListener('DOMContentLoaded', function() {
            timerInterval = setInterval(updateTimer, 1000);
        });
    </script>
</head>
<body>
    <div class="exam-header">
        <h2>${paper.paperName}</h2>
        <div class="timer" id="timer">--:--</div>
    </div>
    
    <div class="answer-card">
        <h3>答题卡</h3>
        <div class="answer-grid">
            <s:iterator value="paper.paperQuestions" status="stat">
                <div class="answer-item" id="card-${stat.index + 1}" onclick="goToQuestion(${stat.index + 1})">${stat.index + 1}</div>
            </s:iterator>
        </div>
    </div>
    
    <div class="questions-container">
        <form id="examForm" action="/exam/submit" method="post">
            <s:iterator value="paper.paperQuestions" status="stat">
                <div class="question" id="question-${stat.index + 1}">
                    <div class="question-header">
                        <span class="question-number">第 ${stat.index + 1} 题</span>
                        <span class="question-score">(${questionScore} 分)</span>
                    </div>
                    <div class="question-content">${question.title}</div>
                    
                    <div class="options">
                        <s:if test="question.type == 1 || question.type == 3">
                            <div class="option">
                                <label><input type="radio" name="answers[${question.id}]" value="A" /> A. ${question.optionA}</label>
                            </div>
                            <div class="option">
                                <label><input type="radio" name="answers[${question.id}]" value="B" /> B. ${question.optionB}</label>
                            </div>
                        </s:if>
                        
                        <s:if test="question.type == 2">
                            <div class="option">
                                <label><input type="checkbox" name="answers[${question.id}]" value="A" /> A. ${question.optionA}</label>
                            </div>
                            <div class="option">
                                <label><input type="checkbox" name="answers[${question.id}]" value="B" /> B. ${question.optionB}</label>
                            </div>
                            <s:if test="question.optionC != null">
                                <div class="option">
                                    <label><input type="checkbox" name="answers[${question.id}]" value="C" /> C. ${question.optionC}</label>
                                </div>
                            </s:if>
                            <s:if test="question.optionD != null">
                                <div class="option">
                                    <label><input type="checkbox" name="answers[${question.id}]" value="D" /> D. ${question.optionD}</label>
                                </div>
                            </s:if>
                        </s:if>
                        
                        <s:if test="question.type == 4">
                            <input type="text" name="answers[${question.id}]" class="fill-input" placeholder="请输入答案" />
                        </s:if>
                    </div>
                </div>
            </s:iterator>
            
            <div class="navigation">
                <button type="button" class="btn btn-danger" onclick="submitExam()">提交试卷</button>
            </div>
        </form>
    </div>
</body>
</html>