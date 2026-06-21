<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="s" uri="/struts-tags" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>在线考试</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: 'Microsoft YaHei', sans-serif; background: #f5f7fa; }
        .header { background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); color: white; padding: 15px 30px; display: flex; justify-content: space-between; align-items: center; }
        .header h2 { font-size: 18px; }
        .timer { background: rgba(255,255,255,0.2); padding: 8px 20px; border-radius: 20px; font-size: 20px; font-weight: bold; }
        .timer.warning { color: #ffc107; }
        .timer.danger { color: #dc3545; }
        .main-content { padding: 30px; display: flex; gap: 30px; }
        .question-area { flex: 1; background: white; border-radius: 12px; padding: 30px; box-shadow: 0 2px 10px rgba(0,0,0,0.08); }
        .question-header { display: flex; justify-content: space-between; margin-bottom: 20px; padding-bottom: 15px; border-bottom: 1px solid #eee; }
        .question-header .question-no { font-size: 24px; font-weight: bold; color: #667eea; }
        .question-header .question-score { color: #666; }
        .question-content { font-size: 18px; line-height: 1.8; margin-bottom: 30px; }
        .options { list-style: none; }
        .options li { margin-bottom: 15px; }
        .options label { display: flex; align-items: center; padding: 15px; border: 2px solid #e0e0e0; border-radius: 8px; cursor: pointer; transition: all 0.3s; }
        .options label:hover { border-color: #667eea; background: #f8f9ff; }
        .options input[type="radio"], .options input[type="checkbox"] { margin-right: 15px; width: 20px; height: 20px; }
        .options .option-label { font-size: 16px; }
        .fill-blank-input { width: 100%; padding: 12px 15px; border: 2px solid #e0e0e0; border-radius: 8px; font-size: 16px; }
        .nav-buttons { display: flex; justify-content: space-between; margin-top: 30px; padding-top: 20px; border-top: 1px solid #eee; }
        .btn { padding: 12px 30px; border: none; border-radius: 8px; font-size: 16px; cursor: pointer; }
        .btn-primary { background: #667eea; color: white; }
        .btn-secondary { background: #6c757d; color: white; }
        .btn-submit { background: #dc3545; color: white; }
        .side-bar { width: 280px; }
        .answer-card { background: white; border-radius: 12px; padding: 25px; box-shadow: 0 2px 10px rgba(0,0,0,0.08); }
        .answer-card h3 { margin-bottom: 20px; color: #333; }
        .answer-grid { display: grid; grid-template-columns: repeat(5, 1fr); gap: 10px; }
        .answer-item { width: 40px; height: 40px; display: flex; align-items: center; justify-content: center; border: 1px solid #ddd; border-radius: 6px; cursor: pointer; font-size: 14px; }
        .answer-item:hover { border-color: #667eea; }
        .answer-item.current { background: #667eea; color: white; }
        .answer-item.answered { background: #d4edda; border-color: #28a745; }
        .confirm-modal { position: fixed; top: 0; left: 0; right: 0; bottom: 0; background: rgba(0,0,0,0.5); display: none; align-items: center; justify-content: center; }
        .confirm-content { background: white; padding: 40px; border-radius: 12px; text-align: center; }
        .confirm-content h3 { margin-bottom: 20px; color: #333; }
        .confirm-content p { margin-bottom: 30px; color: #666; }
        .confirm-buttons { display: flex; gap: 20px; justify-content: center; }
    </style>
    <script>
        var totalSeconds = <s:property value="exam.duration" /> * 60;
        var currentQuestion = 0;
        var answers = {};
        var questions = [];
        
        <s:iterator value="exam.paper.paperQuestions" var="pq">
            questions.push({
                id: <s:property value="pq.question.id" />,
                type: '<s:property value="pq.question.questionType" />',
                score: <s:property value="pq.score" />
            });
        </s:iterator>
        
        function updateTimer() {
            var hours = Math.floor(totalSeconds / 3600);
            var minutes = Math.floor((totalSeconds % 3600) / 60);
            var seconds = totalSeconds % 60;
            
            var timer = document.getElementById('timer');
            timer.innerHTML = String(hours).padStart(2, '0') + ':' + 
                             String(minutes).padStart(2, '0') + ':' + 
                             String(seconds).padStart(2, '0');
            
            if (totalSeconds <= 300) {
                timer.classList.add('warning');
            }
            if (totalSeconds <= 60) {
                timer.classList.add('danger');
            }
            
            if (totalSeconds <= 0) {
                autoSubmit();
                return;
            }
            
            totalSeconds--;
            setTimeout(updateTimer, 1000);
        }
        
        function selectAnswer(questionId, answer) {
            answers[questionId] = answer;
            updateAnswerCard();
        }
        
        function selectMultiple(questionId, option) {
            var current = answers[questionId] || '';
            if (current.includes(option)) {
                current = current.replace(option, '');
            } else {
                current += option;
            }
            answers[questionId] = current;
            updateAnswerCard();
        }
        
        function updateAnswerCard() {
            var items = document.querySelectorAll('.answer-item');
            items.forEach(function(item, index) {
                if (index == currentQuestion) {
                    item.classList.add('current');
                } else {
                    item.classList.remove('current');
                }
                if (answers[questions[index].id]) {
                    item.classList.add('answered');
                } else {
                    item.classList.remove('answered');
                }
            });
        }
        
        function goToQuestion(index) {
            currentQuestion = index;
            document.getElementById('questionForm').submit();
        }
        
        function prevQuestion() {
            if (currentQuestion > 0) {
                currentQuestion--;
                document.getElementById('questionForm').submit();
            }
        }
        
        function nextQuestion() {
            if (currentQuestion < questions.length - 1) {
                currentQuestion++;
                document.getElementById('questionForm').submit();
            }
        }
        
        function showConfirm() {
            document.getElementById('confirmModal').style.display = 'flex';
        }
        
        function hideConfirm() {
            document.getElementById('confirmModal').style.display = 'none';
        }
        
        function submitExam() {
            var form = document.getElementById('answerForm');
            var answerData = '';
            for (var key in answers) {
                if (answerData) answerData += '&';
                answerData += key + '=' + encodeURIComponent(answers[key]);
            }
            document.getElementById('answerData').value = answerData;
            form.submit();
        }
        
        function autoSubmit() {
            alert('考试时间已到，正在自动提交...');
            submitExam();
        }
        
        window.onload = function() {
            updateTimer();
            updateAnswerCard();
        };
    </script>
</head>
<body>
    <div class="header">
        <h2><s:property value="exam.title" /></h2>
        <div id="timer" class="timer">00:00:00</div>
    </div>
    
    <div class="main-content">
        <div class="question-area">
            <s:form id="questionForm" action="start" method="post">
                <input type="hidden" name="id" value="<s:property value='exam.id' />">
                <input type="hidden" name="currentQuestion" id="currentQuestion" value="0">
            </s:form>
            
            <s:iterator value="exam.paper.paperQuestions" var="pq" status="status">
                <div class="question-header">
                    <span class="question-no">第 <s:property value="pq.questionNo" /> 题</span>
                    <span class="question-score">（<s:property value="pq.question.questionTypeDesc" />，<s:property value="pq.score" />分）</span>
                </div>
                
                <div class="question-content">
                    <s:property value="pq.question.content" />
                </div>
                
                <s:if test="pq.question.questionType == 'single_choice' || pq.question.questionType == 'judgment'">
                    <ul class="options">
                        <s:iterator value="pq.question.options" var="opt">
                            <li>
                                <label>
                                    <input type="radio" name="answer_<s:property value='pq.question.id' />" 
                                           onclick="selectAnswer(<s:property value='pq.question.id' />, '<s:property value='opt.optionLabel' />')">
                                    <span class="option-label"><s:property value="opt.optionLabel" />. <s:property value="opt.optionContent" /></span>
                                </label>
                            </li>
                        </s:iterator>
                    </ul>
                </s:if>
                
                <s:if test="pq.question.questionType == 'multiple_choice'">
                    <ul class="options">
                        <s:iterator value="pq.question.options" var="opt">
                            <li>
                                <label>
                                    <input type="checkbox" name="answer_<s:property value='pq.question.id' />" 
                                           onclick="selectMultiple(<s:property value='pq.question.id' />, '<s:property value='opt.optionLabel' />')">
                                    <span class="option-label"><s:property value="opt.optionLabel" />. <s:property value="opt.optionContent" /></span>
                                </label>
                            </li>
                        </s:iterator>
                    </ul>
                </s:if>
                
                <s:if test="pq.question.questionType == 'fill_blank'">
                    <input type="text" class="fill-blank-input" 
                           onchange="selectAnswer(<s:property value='pq.question.id' />, this.value)"
                           placeholder="请输入答案">
                </s:if>
                
                <div class="nav-buttons">
                    <button type="button" class="btn btn-secondary" onclick="prevQuestion()" <s:if test="status.first">disabled</s:if>>上一题</button>
                    <button type="button" class="btn btn-submit" onclick="showConfirm()">交卷</button>
                    <button type="button" class="btn btn-primary" onclick="nextQuestion()" <s:if test="status.last">disabled</s:if>>下一题</button>
                </div>
            </s:iterator>
        </div>
        
        <div class="side-bar">
            <div class="answer-card">
                <h3>答题卡</h3>
                <div class="answer-grid">
                    <s:iterator value="exam.paper.paperQuestions" var="pq" status="status">
                        <div class="answer-item" onclick="goToQuestion(<s:property value='status.index' />)">
                            <s:property value="pq.questionNo" />
                        </div>
                    </s:iterator>
                </div>
                <div style="margin-top: 20px; font-size: 12px; color: #999;">
                    <p>已答：<span id="answeredCount">0</span> / <s:property value="exam.paper.questionCount" /></p>
                </div>
            </div>
        </div>
    </div>
    
    <div id="confirmModal" class="confirm-modal">
        <div class="confirm-content">
            <h3>确认交卷</h3>
            <p>确定要提交试卷吗？提交后将无法修改答案。</p>
            <div class="confirm-buttons">
                <button type="button" class="btn btn-secondary" onclick="hideConfirm()">取消</button>
                <button type="button" class="btn btn-submit" onclick="submitExam()">确认提交</button>
            </div>
        </div>
    </div>
    
    <form id="answerForm" action="<s:url action='submit' namespace='/exam' />" method="post">
        <input type="hidden" name="id" value="<s:property value='exam.id' />">
        <input type="hidden" name="answerData" id="answerData">
    </form>
</body>
</html>