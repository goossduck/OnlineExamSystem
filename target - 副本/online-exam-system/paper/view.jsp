<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="s" uri="/struts-tags" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>试卷详情</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: 'Microsoft YaHei', sans-serif; background: #f5f7fa; }
        .header { background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); color: white; padding: 20px 30px; }
        .header h1 { font-size: 22px; }
        .main-content { padding: 30px; max-width: 1000px; margin: 0 auto; }
        .paper-info { background: white; border-radius: 12px; padding: 25px; box-shadow: 0 2px 10px rgba(0,0,0,0.08); margin-bottom: 30px; }
        .info-row { display: flex; margin-bottom: 15px; }
        .info-label { width: 100px; font-weight: 500; color: #666; }
        .info-value { flex: 1; color: #333; }
        .question-section { background: white; border-radius: 12px; padding: 25px; box-shadow: 0 2px 10px rgba(0,0,0,0.08); }
        .question-item { padding: 20px; border-bottom: 1px solid #eee; }
        .question-item:last-child { border-bottom: none; }
        .question-header { display: flex; justify-content: space-between; margin-bottom: 10px; }
        .question-type { background: #667eea; color: white; padding: 4px 12px; border-radius: 20px; font-size: 12px; }
        .question-score { color: #f59e0b; font-weight: 600; }
        .question-content { margin-bottom: 10px; line-height: 1.6; }
        .question-options { margin-left: 20px; }
        .option-item { margin-bottom: 8px; }
        .btn-back { background: #6c757d; color: white; padding: 10px 25px; border: none; border-radius: 5px; cursor: pointer; font-size: 14px; }
        .btn-publish { background: #10b981; color: white; padding: 10px 25px; border: none; border-radius: 5px; cursor: pointer; font-size: 14px; margin-left: 10px; }
        .btn-start { background: #667eea; color: white; padding: 10px 25px; border: none; border-radius: 5px; cursor: pointer; font-size: 14px; margin-left: 10px; }
        .status-tag { padding: 4px 12px; border-radius: 20px; font-size: 12px; font-weight: 500; }
        .status-draft { background: #f3f4f6; color: #6b7280; }
        .status-published { background: #d1fae5; color: #059669; }
        .action-buttons { margin-top: 20px; }
    </style>
</head>
<body>
    <div class="header">
        <h1>试卷详情</h1>
    </div>
    
    <div class="main-content">
        <div class="paper-info">
            <div class="info-row">
                <span class="info-label">试卷名称：</span>
                <span class="info-value"><s:property value="paper.title" /></span>
            </div>
            <div class="info-row">
                <span class="info-label">科目：</span>
                <span class="info-value"><s:property value="paper.subject" /></span>
            </div>
            <div class="info-row">
                <span class="info-label">状态：</span>
                <span class="info-value">
                    <s:if test="paper.status == 'draft'">
                        <span class="status-tag status-draft">草稿</span>
                    </s:if>
                    <s:else>
                        <span class="status-tag status-published">已发布</span>
                    </s:else>
                </span>
            </div>
            <div class="info-row">
                <span class="info-label">题目数量：</span>
                <span class="info-value"><s:property value="paper.paperQuestions.size()" /> 道</span>
            </div>
            <div class="info-row">
                <span class="info-label">创建时间：</span>
                <span class="info-value"><s:property value="paper.createdTime" /></span>
            </div>
            <div class="info-row">
                <span class="info-label">描述：</span>
                <span class="info-value"><s:property value="paper.description" default="无" /></span>
            </div>
        </div>
        
        <div class="question-section">
            <h3 style="margin-bottom: 20px; color: #333;">试题列表</h3>
            
            <s:if test="paper.paperQuestions != null && paper.paperQuestions.size() > 0">
                <s:iterator value="paper.paperQuestions" var="pq" status="stat">
                    <div class="question-item">
                        <div class="question-header">
                            <span class="question-type"><s:property value="pq.question.questionTypeDesc" /></span>
                            <span class="question-score">第 <s:property value="stat.index + 1" /> 题，<s:property value="pq.question.score" /> 分</span>
                        </div>
                        <div class="question-content">
                            <s:property value="pq.question.content" />
                        </div>
                        <div class="question-options">
                            <s:if test="pq.question.questionType == 'single_choice' || pq.question.questionType == 'multiple_choice'">
                                <div class="option-item">A. <s:property value="pq.question.optionA" /></div>
                                <div class="option-item">B. <s:property value="pq.question.optionB" /></div>
                                <div class="option-item">C. <s:property value="pq.question.optionC" /></div>
                                <div class="option-item">D. <s:property value="pq.question.optionD" /></div>
                            </s:if>
                            <s:elseif test="pq.question.questionType == 'judgment'">
                                <div class="option-item">正确</div>
                                <div class="option-item">错误</div>
                            </s:else>
                        </div>
                        <div style="margin-top: 10px; color: #059669; font-weight: 500;">
                            参考答案：<s:property value="pq.question.answer" />
                        </div>
                    </div>
                </s:iterator>
            </s:if>
            <s:else>
                <p style="text-align: center; color: #999; padding: 40px;">暂无试题</p>
            </s:else>
            
            <div class="action-buttons">
                <button class="btn-back" onclick="window.location.href='<s:url action='list' namespace='/paper' />'">返回列表</button>
                <s:if test="paper.status == 'draft'">
                    <button class="btn-publish" onclick="window.location.href='<s:url action='publish' namespace='/paper' />?id=<s:property value="paper.id" />'">发布试卷</button>
                </s:if>
                <s:if test="paper.status == 'published'">
                    <button class="btn-start" onclick="window.location.href='<s:url action='start' namespace='/exam' />?paperId=<s:property value="paper.id" />'">开始考试</button>
                </s:if>
            </div>
        </div>
    </div>
</body>
</html>