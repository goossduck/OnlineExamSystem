<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="s" uri="/struts-tags" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>添加试题</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: 'Microsoft YaHei', sans-serif; background: #f5f7fa; }
        .header { background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); color: white; padding: 20px 30px; }
        .header h1 { font-size: 22px; }
        .main-content { padding: 30px; max-width: 800px; margin: 0 auto; }
        .form-container { background: white; padding: 30px; border-radius: 10px; box-shadow: 0 2px 10px rgba(0,0,0,0.08); }
        .form-group { margin-bottom: 20px; }
        .form-group label { display: block; margin-bottom: 8px; color: #555; font-weight: 500; }
        .form-group input, .form-group textarea, .form-group select { width: 100%; padding: 10px 15px; border: 1px solid #ddd; border-radius: 5px; font-size: 14px; }
        .form-group textarea { height: 100px; resize: vertical; }
        .option-row { display: flex; gap: 10px; margin-bottom: 10px; }
        .option-row input { flex: 1; }
        .option-row label { margin-bottom: 0; display: flex; align-items: center; padding-right: 10px; }
        .btn-submit { background: #667eea; color: white; padding: 12px 30px; border: none; border-radius: 5px; cursor: pointer; font-size: 16px; }
        .btn-back { background: #6c757d; color: white; padding: 12px 30px; border: none; border-radius: 5px; cursor: pointer; font-size: 16px; margin-left: 10px; }
        .btn-group { margin-top: 30px; }
        .correct-options { margin-top: 15px; }
        .correct-options label { display: inline-block; margin-right: 15px; }
    </style>
    <script>
        function toggleOptions() {
            var type = document.getElementById('question.questionType').value;
            var optionsDiv = document.getElementById('optionsDiv');
            var fillBlankDiv = document.getElementById('fillBlankDiv');
            
            if (type == 'single_choice' || type == 'multiple_choice') {
                optionsDiv.style.display = 'block';
                fillBlankDiv.style.display = 'none';
            } else if (type == 'judgment') {
                optionsDiv.style.display = 'block';
                fillBlankDiv.style.display = 'none';
                document.getElementById('optionC').value = '';
                document.getElementById('optionD').value = '';
            } else if (type == 'fill_blank') {
                optionsDiv.style.display = 'none';
                fillBlankDiv.style.display = 'block';
            }
        }
    </script>
</head>
<body>
    <div class="header">
        <h1>添加试题</h1>
    </div>
    
    <div class="main-content">
        <div class="form-container">
            <!-- 错误消息显示 -->
            <s:if test="hasActionErrors()">
                <div style="background: #f8d7da; border: 1px solid #f5c6cb; border-radius: 5px; padding: 15px; margin-bottom: 20px;">
                    <ul style="list-style: none; padding: 0; margin: 0;">
                        <s:iterator value="actionErrors">
                            <li style="color: #721c24; margin-bottom: 5px;">&bull; <s:property /></li>
                        </s:iterator>
                    </ul>
                </div>
            </s:if>
            
            <s:form action="add" method="post">
                <div class="form-group">
                    <label>题型 <span style="color:red;">*</span></label>
                    <select name="question.questionType" id="question.questionType" onchange="toggleOptions()" required>
                        <option value="" disabled>请选择题型</option>
                        <option value="single_choice" selected>单选题</option>
                        <option value="multiple_choice">多选题</option>
                        <option value="judgment">判断题</option>
                        <option value="fill_blank">填空题</option>
                    </select>
                </div>
                
                <div class="form-group">
                    <label>题干</label>
                    <textarea name="question.content" placeholder="请输入题目内容"></textarea>
                </div>
                
                <div class="form-group">
                    <label>科目</label>
                    <input type="text" name="question.subject" placeholder="请输入科目">
                </div>
                
                <div class="form-group">
                    <label>难度</label>
                    <select name="question.difficulty">
                        <option value="easy">简单</option>
                        <option value="medium">中等</option>
                        <option value="hard">困难</option>
                    </select>
                </div>
                
                <div class="form-group">
                    <label>分值</label>
                    <input type="number" name="question.score" value="5" min="1" max="100">
                </div>
                
                <div id="optionsDiv" class="form-group">
                    <label>选项</label>
                    <div class="option-row">
                        <label>A</label>
                        <input type="text" name="optionA" id="optionA" placeholder="选项A内容">
                    </div>
                    <div class="option-row">
                        <label>B</label>
                        <input type="text" name="optionB" id="optionB" placeholder="选项B内容">
                    </div>
                    <div class="option-row">
                        <label>C</label>
                        <input type="text" name="optionC" id="optionC" placeholder="选项C内容">
                    </div>
                    <div class="option-row">
                        <label>D</label>
                        <input type="text" name="optionD" id="optionD" placeholder="选项D内容">
                    </div>
                    
                    <div class="correct-options">
                        <label>正确答案：</label>
                        <label><input type="checkbox" name="correctOptions" value="A"> A</label>
                        <label><input type="checkbox" name="correctOptions" value="B"> B</label>
                        <label><input type="checkbox" name="correctOptions" value="C"> C</label>
                        <label><input type="checkbox" name="correctOptions" value="D"> D</label>
                    </div>
                </div>
                
                <div id="fillBlankDiv" class="form-group" style="display: none;">
                    <label>正确答案</label>
                    <input type="text" name="question.correctAnswer" placeholder="请输入正确答案">
                </div>
                
                <div class="form-group">
                    <label>答案解析</label>
                    <textarea name="question.analysis" placeholder="请输入答案解析（可选）"></textarea>
                </div>
                
                <div class="btn-group">
                    <button type="submit" class="btn-submit">保存</button>
                    <button type="button" class="btn-back" onclick="window.location.href='<s:url action='list' namespace='/question' />'">返回</button>
                </div>
            </s:form>
        </div>
    </div>
</body>
</html>