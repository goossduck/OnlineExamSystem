<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="s" uri="/struts-tags" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>编辑试题</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: 'Microsoft YaHei', sans-serif; background: #f5f7fa; }
        .header { background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); color: white; padding: 20px 30px; }
        .header h1 { font-size: 22px; }
        .main-content { padding: 30px; max-width: 800px; margin: 0 auto; }
        .form-container { background: white; border-radius: 12px; padding: 25px; box-shadow: 0 2px 10px rgba(0,0,0,0.08); }
        .form-group { margin-bottom: 20px; }
        .form-group label { display: block; margin-bottom: 8px; color: #555; font-weight: 500; }
        .form-group input, .form-group textarea, .form-group select { width: 100%; padding: 10px 15px; border: 1px solid #ddd; border-radius: 5px; font-size: 14px; }
        .form-group textarea { min-height: 100px; resize: vertical; }
        .option-group { display: grid; grid-template-columns: repeat(2, 1fr); gap: 15px; }
        .btn-submit { background: #667eea; color: white; padding: 12px 30px; border: none; border-radius: 5px; cursor: pointer; font-size: 16px; }
        .btn-back { background: #6c757d; color: white; padding: 12px 30px; border: none; border-radius: 5px; cursor: pointer; font-size: 16px; margin-left: 10px; }
    </style>
</head>
<body>
    <div class="header">
        <h1>编辑试题</h1>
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
            
            <s:form action="edit" method="post">
                <input type="hidden" name="question.id" value="<s:property value="question.id" />">
                
                <div class="form-group">
                    <label>题型</label>
                    <select name="question.questionType" id="questionType" onchange="toggleOptions()" required>
                        <option value="single_choice" <s:if test="question.questionType == 'single_choice'">selected</s:if>>单选题</option>
                        <option value="multiple_choice" <s:if test="question.questionType == 'multiple_choice'">selected</s:if>>多选题</option>
                        <option value="judgment" <s:if test="question.questionType == 'judgment'">selected</s:if>>判断题</option>
                        <option value="fill_blank" <s:if test="question.questionType == 'fill_blank'">selected</s:if>>填空题</option>
                    </select>
                </div>
                
                <div class="form-group">
                    <label>题目内容</label>
                    <textarea name="question.content" placeholder="请输入题目内容" required><s:property value="question.content" /></textarea>
                </div>
                
                <div class="form-group" id="optionA-group">
                    <label>选项 A</label>
                    <input type="text" name="optionA" placeholder="请输入选项A" value="<s:property value="optionA" />">
                </div>
                
                <div class="form-group" id="optionB-group">
                    <label>选项 B</label>
                    <input type="text" name="optionB" placeholder="请输入选项B" value="<s:property value="optionB" />">
                </div>
                
                <div class="form-group" id="optionC-group">
                    <label>选项 C</label>
                    <input type="text" name="optionC" placeholder="请输入选项C" value="<s:property value="optionC" />">
                </div>
                
                <div class="form-group" id="optionD-group">
                    <label>选项 D</label>
                    <input type="text" name="optionD" placeholder="请输入选项D" value="<s:property value="optionD" />">
                </div>
                
                <div class="form-group" id="correctOptions-group">
                    <label>正确答案</label>
                    <input type="text" name="correctOptions" placeholder="请输入正确答案（如：A、AB、ABC等）" required value="<s:property value="correctOptions" />">
                </div>
                
                <div class="form-group">
                    <label>难度级别</label>
                    <select name="question.difficulty" required>
                        <option value="easy" <s:if test="question.difficulty == 'easy'">selected</s:if>>简单</option>
                        <option value="medium" <s:if test="question.difficulty == 'medium'">selected</s:if>>中等</option>
                        <option value="hard" <s:if test="question.difficulty == 'hard'">selected</s:if>>困难</option>
                    </select>
                </div>
                
                <div class="form-group">
                    <label>分值</label>
                    <input type="number" name="question.score" min="1" max="100" value="<s:property value="question.score" />">
                </div>
                
                <div class="form-group">
                    <label>科目</label>
                    <input type="text" name="question.subject" placeholder="请输入科目" value="<s:property value="question.subject" />">
                </div>
                
                <div class="form-group">
                    <label>解析（可选）</label>
                    <textarea name="question.analysis" placeholder="请输入题目解析"><s:property value="question.analysis" /></textarea>
                </div>
                
                <button type="submit" class="btn-submit">保存修改</button>
                <button type="button" class="btn-back" onclick="window.location.href='<s:url action='list' namespace='/question' />'">返回列表</button>
            </s:form>
        </div>
    </div>
    
    <script>
        function toggleOptions() {
            var type = document.getElementById('questionType').value;
            
            var optionA = document.getElementById('optionA-group');
            var optionB = document.getElementById('optionB-group');
            var optionC = document.getElementById('optionC-group');
            var optionD = document.getElementById('optionD-group');
            var correctOptions = document.getElementById('correctOptions-group');
            
            if (type === 'fill_blank') {
                // 填空题隐藏所有选项
                optionA.style.display = 'none';
                optionB.style.display = 'none';
                optionC.style.display = 'none';
                optionD.style.display = 'none';
            } else {
                // 其他题型显示选项
                optionA.style.display = 'block';
                optionB.style.display = 'block';
                
                if (type === 'judgment') {
                    // 判断题只显示A和B选项
                    optionC.style.display = 'none';
                    optionD.style.display = 'none';
                } else {
                    // 单选和多选显示所有选项
                    optionC.style.display = 'block';
                    optionD.style.display = 'block';
                }
            }
        }
        
        // 页面加载时初始化选项显示状态
        window.onload = function() {
            toggleOptions();
        };
    </script>
</body>
</html>