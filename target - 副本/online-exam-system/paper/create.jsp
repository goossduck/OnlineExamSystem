<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="s" uri="/struts-tags" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>手动组卷</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: 'Microsoft YaHei', sans-serif; background: #f5f7fa; }
        .header { background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); color: white; padding: 20px 30px; }
        .header h1 { font-size: 22px; }
        .main-content { padding: 30px; max-width: 1200px; margin: 0 auto; }
        .form-container { display: flex; gap: 30px; }
        .left-panel { flex: 1; background: white; border-radius: 12px; padding: 25px; box-shadow: 0 2px 10px rgba(0,0,0,0.08); }
        .right-panel { width: 400px; background: white; border-radius: 12px; padding: 25px; box-shadow: 0 2px 10px rgba(0,0,0,0.08); }
        .form-group { margin-bottom: 20px; }
        .form-group label { display: block; margin-bottom: 8px; color: #555; font-weight: 500; }
        .form-group input, .form-group textarea, .form-group select { width: 100%; padding: 10px 15px; border: 1px solid #ddd; border-radius: 5px; font-size: 14px; }
        .question-list { max-height: 600px; overflow-y: auto; }
        .question-item { padding: 15px; border: 1px solid #eee; border-radius: 8px; margin-bottom: 10px; display: flex; align-items: flex-start; gap: 15px; }
        .question-item:hover { border-color: #667eea; }
        .question-item input[type="checkbox"] { margin-top: 5px; }
        .question-info { flex: 1; }
        .question-info h4 { margin-bottom: 5px; color: #333; }
        .question-info p { color: #666; font-size: 14px; }
        .selected-questions { max-height: 400px; overflow-y: auto; }
        .selected-item { padding: 10px; background: #e8f5e9; border-radius: 5px; margin-bottom: 8px; font-size: 14px; }
        .summary { padding: 20px; background: #f8f9fa; border-radius: 8px; margin-bottom: 20px; }
        .summary-item { display: flex; justify-content: space-between; margin-bottom: 10px; }
        .btn-submit { background: #667eea; color: white; padding: 12px 30px; border: none; border-radius: 5px; cursor: pointer; font-size: 16px; width: 100%; }
        .btn-back { background: #6c757d; color: white; padding: 12px 30px; border: none; border-radius: 5px; cursor: pointer; font-size: 16px; width: 100%; margin-top: 10px; }
    </style>
</head>
<body>
    <div class="header">
        <h1>手动组卷</h1>
    </div>
    
    <div class="main-content">
        <div class="form-container">
            <div class="left-panel">
                <h3 style="margin-bottom: 20px; color: #333;">试卷信息</h3>
                
                <s:form action="create" method="post">
                    <div class="form-group">
                        <label>试卷名称</label>
                        <input type="text" name="paper.title" placeholder="请输入试卷名称" required>
                    </div>
                    
                    <div class="form-group">
                        <label>科目</label>
                        <input type="text" name="paper.subject" placeholder="请输入科目" required>
                    </div>
                    
                    <div class="form-group">
                        <label>试卷描述</label>
                        <textarea name="paper.description" placeholder="请输入试卷描述（可选）"></textarea>
                    </div>
                    
                    <h3 style="margin-top: 30px; margin-bottom: 20px; color: #333;">选择试题</h3>
                    
                    <div class="question-list">
                        <s:iterator value="questions">
                            <div class="question-item">
                                <input type="checkbox" name="selectedQuestions" value="<s:property value='id' />">
                                <div class="question-info">
                                    <h4><s:property value="questionTypeDesc" /> - <s:property value="score" />分</h4>
                                    <p><s:property value="content.length() > 50 ? content.substring(0, 50) + '...' : content" /></p>
                                </div>
                            </div>
                        </s:iterator>
                    </div>
                    
                    <button type="submit" class="btn-submit">保存试卷</button>
                    <button type="button" class="btn-back" onclick="window.location.href='<s:url action='list' namespace='/paper' />'">返回</button>
                </s:form>
            </div>
            
            <div class="right-panel">
                <h3 style="margin-bottom: 20px; color: #333;">已选试题</h3>
                
                <div class="selected-questions" id="selectedQuestions">
                    <p style="color: #999;">请从左侧选择试题</p>
                </div>
                
                <div class="summary">
                    <div class="summary-item">
                        <span>题目数量：</span>
                        <span id="questionCount">0</span>
                    </div>
                    <div class="summary-item">
                        <span>试卷总分：</span>
                        <span id="totalScore">0</span>分
                    </div>
                </div>
            </div>
        </div>
    </div>
    
    <script>
        var checkboxes = document.querySelectorAll('input[name="selectedQuestions"]');
        var questionCount = document.getElementById('questionCount');
        var totalScore = document.getElementById('totalScore');
        var selectedDiv = document.getElementById('selectedQuestions');
        
        checkboxes.forEach(function(cb) {
            cb.addEventListener('change', function() {
                updateSummary();
            });
        });
        
        function updateSummary() {
            var count = 0;
            var score = 0;
            var selectedHtml = '';
            
            checkboxes.forEach(function(cb) {
                if (cb.checked) {
                    count++;
                    score += parseInt(cb.getAttribute('data-score') || 5);
                    var parent = cb.parentElement;
                    var info = parent.querySelector('.question-info');
                    if (info) {
                        selectedHtml += '<div class="selected-item">' + info.querySelector('h4').textContent + '</div>';
                    }
                }
            });
            
            questionCount.textContent = count;
            totalScore.textContent = score;
            
            if (count > 0) {
                selectedDiv.innerHTML = selectedHtml;
            } else {
                selectedDiv.innerHTML = '<p style="color: #999;">请从左侧选择试题</p>';
            }
        }
    </script>
</body>
</html>