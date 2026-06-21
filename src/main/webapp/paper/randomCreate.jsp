<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="s" uri="/struts-tags" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>随机组卷</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: 'Microsoft YaHei', sans-serif; background: #f5f7fa; }
        .header { background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); color: white; padding: 20px 30px; }
        .header h1 { font-size: 22px; }
        .main-content { padding: 30px; max-width: 600px; margin: 0 auto; }
        .form-container { background: white; padding: 30px; border-radius: 12px; box-shadow: 0 2px 10px rgba(0,0,0,0.08); }
        .form-group { margin-bottom: 20px; }
        .form-group label { display: block; margin-bottom: 8px; color: #555; font-weight: 500; }
        .form-group input, .form-group textarea, .form-group select { width: 100%; padding: 10px 15px; border: 1px solid #ddd; border-radius: 5px; font-size: 14px; }
        .question-counts { display: grid; grid-template-columns: repeat(2, 1fr); gap: 15px; }
        .question-counts input { width: 100%; }
        .btn-submit { background: #667eea; color: white; padding: 12px 30px; border: none; border-radius: 5px; cursor: pointer; font-size: 16px; width: 100%; }
        .btn-back { background: #6c757d; color: white; padding: 12px 30px; border: none; border-radius: 5px; cursor: pointer; font-size: 16px; width: 100%; margin-top: 10px; }
    </style>
</head>
<body>
    <div class="header">
        <h1>随机组卷</h1>
    </div>
    
    <div class="main-content">
        <div class="form-container">
            <s:form action="randomCreate" method="post">
                <div class="form-group">
                    <label>试卷名称</label>
                    <input type="text" name="paper.title" placeholder="请输入试卷名称" required>
                </div>
                
                <div class="form-group">
                    <label>科目</label>
                    <input type="text" name="subject" placeholder="请输入科目" required>
                </div>
                
                <div class="form-group">
                    <label>试卷描述</label>
                    <textarea name="paper.description" placeholder="请输入试卷描述（可选）"></textarea>
                </div>
                
                <div class="form-group">
                    <label>难度级别</label>
                    <select name="difficulty">
                        <option value="">全部难度</option>
                        <option value="easy">简单</option>
                        <option value="medium">中等</option>
                        <option value="hard">困难</option>
                    </select>
                </div>
                
                <h3 style="margin-top: 30px; margin-bottom: 15px; color: #333;">题目数量设置</h3>
                
                <div class="question-counts">
                    <div class="form-group">
                        <label>单选题数量</label>
                        <input type="number" name="singleCount" value="5" min="0" max="50">
                    </div>
                    <div class="form-group">
                        <label>多选题数量</label>
                        <input type="number" name="multipleCount" value="3" min="0" max="30">
                    </div>
                    <div class="form-group">
                        <label>判断题数量</label>
                        <input type="number" name="judgmentCount" value="2" min="0" max="30">
                    </div>
                    <div class="form-group">
                        <label>填空题数量</label>
                        <input type="number" name="fillBlankCount" value="2" min="0" max="30">
                    </div>
                </div>
                
                <button type="submit" class="btn-submit">生成试卷</button>
                <button type="button" class="btn-back" onclick="window.location.href='<s:url action='list' namespace='/paper' />'">返回</button>
            </s:form>
        </div>
    </div>
</body>
</html>