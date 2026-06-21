<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="s" uri="/struts-tags" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>编辑试题</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f4f4f4;
            margin: 0;
            padding: 20px;
        }
        .container {
            max-width: 800px;
            margin: 0 auto;
            background-color: white;
            padding: 40px;
            border-radius: 8px;
            box-shadow: 0 0 10px rgba(0,0,0,0.1);
            margin-top: 20px;
        }
        h2 {
            text-align: center;
            margin-bottom: 30px;
            color: #333;
        }
        .form-group {
            margin-bottom: 20px;
        }
        .form-group label {
            display: block;
            margin-bottom: 5px;
            color: #666;
        }
        .form-group input, .form-group select, .form-group textarea {
            width: 100%;
            padding: 10px;
            border: 1px solid #ddd;
            border-radius: 4px;
            box-sizing: border-box;
            font-size: 14px;
        }
        .form-group textarea {
            height: 100px;
        }
        .btn {
            padding: 12px 30px;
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
        .btn-secondary {
            background-color: #607D8B;
        }
        .options {
            display: none;
        }
        .options.active {
            display: block;
        }
    </style>
    <script>
        function toggleOptions() {
            var type = document.getElementById('type').value;
            var options = document.getElementById('options');
            var fillAnswer = document.getElementById('fillAnswer');
            
            if (type == 1 || type == 2 || type == 3) {
                options.classList.add('active');
                fillAnswer.style.display = 'none';
            } else if (type == 4) {
                options.classList.remove('active');
                fillAnswer.style.display = 'block';
            } else {
                options.classList.remove('active');
                fillAnswer.style.display = 'none';
            }
        }
        
        window.onload = function() {
            toggleOptions();
        };
    </script>
</head>
<body>
    <div style="background-color: #333; padding: 15px 20px; margin: -20px -20px 20px -20px;">
        <div style="max-width: 1200px; margin: 0 auto; display: flex; justify-content: space-between; align-items: center;">
            <div style="color: white; font-size: 18px; font-weight: bold;">在线考试系统 - 教师端</div>
            <div>
                <a href="<s:url action='list' namespace='/question'/>" style="color: white; text-decoration: none; margin-right: 20px; padding: 5px 10px; background-color: #4CAF50; border-radius: 4px;">题库管理</a>
                <a href="<s:url action='list' namespace='/paper'/>" style="color: white; text-decoration: none; margin-right: 20px; padding: 5px 10px; border-radius: 4px;">试卷管理</a>
                <a href="<s:url action='teacherList' namespace='/score'/>" style="color: white; text-decoration: none; margin-right: 20px; padding: 5px 10px; border-radius: 4px;">成绩管理</a>
                <a href="<s:url action='logout' namespace='/user'/>" style="color: white; text-decoration: none; padding: 5px 10px; border-radius: 4px;">退出登录</a>
            </div>
        </div>
    </div>
    <div class="container">
        <h2>编辑试题</h2>
        <s:form action="update" namespace="/question" method="post" theme="simple">
            <input type="hidden" name="question.id" value="${question.id}" />
            
            <div class="form-group">
                <label>题型 <span style="color:red">*</span></label>
                <select name="question.type" id="type" onchange="toggleOptions()" required>
                    <option value="1" <s:if test="question.type == 1">selected</s:if>>单选题</option>
                    <option value="2" <s:if test="question.type == 2">selected</s:if>>多选题</option>
                    <option value="3" <s:if test="question.type == 3">selected</s:if>>判断题</option>
                    <option value="4" <s:if test="question.type == 4">selected</s:if>>填空题</option>
                </select>
            </div>
            
            <div class="form-group">
                <label>题目内容 <span style="color:red">*</span></label>
                <textarea name="question.title" required>${question.title}</textarea>
            </div>
            
            <div id="options" class="options">
                <div class="form-group">
                    <label>选项A <span style="color:red">*</span></label>
                    <input type="text" name="question.optionA" value="${question.optionA}" />
                </div>
                <div class="form-group">
                    <label>选项B <span style="color:red">*</span></label>
                    <input type="text" name="question.optionB" value="${question.optionB}" />
                </div>
                <div class="form-group">
                    <label>选项C</label>
                    <input type="text" name="question.optionC" value="${question.optionC}" />
                </div>
                <div class="form-group">
                    <label>选项D</label>
                    <input type="text" name="question.optionD" value="${question.optionD}" />
                </div>
            </div>
            
            <div id="fillAnswer">
                <div class="form-group">
                    <label>正确答案 <span style="color:red">*</span></label>
                    <input type="text" name="question.answer" value="${question.answer}" />
                </div>
            </div>
            
            <div class="form-group">
                <label>科目 <span style="color:red">*</span></label>
                <input type="text" name="question.subject" value="${question.subject}" required />
            </div>
            
            <div class="form-group">
                <label>知识点</label>
                <input type="text" name="question.knowledge" value="${question.knowledge}" />
            </div>
            
            <div class="form-group">
                <label>难度 <span style="color:red">*</span></label>
                <select name="question.difficulty" required>
                    <option value="easy" <s:if test='question.difficulty == "easy"'>selected</s:if>>简单</option>
                    <option value="medium" <s:if test='question.difficulty == "medium"'>selected</s:if>>中等</option>
                    <option value="hard" <s:if test='question.difficulty == "hard"'>selected</s:if>>困难</option>
                </select>
            </div>
            
            <div class="form-group">
                <label>分值 <span style="color:red">*</span></label>
                <input type="number" name="question.score" value="${question.score}" required />
            </div>
            
            <div style="text-align: center;">
                <button type="submit" class="btn">保存</button>
                <a href="/question/list" class="btn btn-secondary" style="margin-left: 10px;">返回</a>
            </div>
        </s:form>
    </div>
</body>
</html>