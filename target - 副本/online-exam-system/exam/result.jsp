<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="s" uri="/struts-tags" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>考试结果</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: 'Microsoft YaHei', sans-serif; background: #f5f7fa; }
        .header { background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); color: white; padding: 20px 30px; }
        .header h1 { font-size: 22px; }
        .main-content { padding: 30px; max-width: 800px; margin: 0 auto; }
        .result-container { background: white; border-radius: 12px; padding: 30px; box-shadow: 0 2px 10px rgba(0,0,0,0.08); text-align: center; }
        .score-circle { width: 150px; height: 150px; border-radius: 50%; background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); margin: 0 auto 30px; display: flex; align-items: center; justify-content: center; }
        .score-value { font-size: 48px; color: white; font-weight: bold; }
        .result-info { margin-bottom: 30px; }
        .info-row { display: flex; justify-content: space-between; padding: 12px 0; border-bottom: 1px solid #eee; }
        .info-label { color: #666; }
        .info-value { font-weight: 500; color: #333; }
        .btn-back { background: #667eea; color: white; padding: 12px 30px; border: none; border-radius: 5px; cursor: pointer; font-size: 16px; text-decoration: none; display: inline-block; }
        .btn-review { background: #10b981; color: white; padding: 12px 30px; border: none; border-radius: 5px; cursor: pointer; font-size: 16px; text-decoration: none; display: inline-block; margin-left: 10px; }
        .pass-message { color: #10b981; font-size: 24px; font-weight: bold; margin-bottom: 20px; }
        .fail-message { color: #ef4444; font-size: 24px; font-weight: bold; margin-bottom: 20px; }
    </style>
</head>
<body>
    <div class="header">
        <h1>考试结果</h1>
    </div>
    
    <div class="main-content">
        <div class="result-container">
            <div class="score-circle">
                <div class="score-value"><s:property value="score" /></div>
            </div>
            
            <s:if test="score >= 60">
                <div class="pass-message">🎉 恭喜你通过了考试！</div>
            </s:if>
            <s:else>
                <div class="fail-message">😔 很遗憾，未通过考试</div>
            </s:else>
            
            <div class="result-info">
                <div class="info-row">
                    <span class="info-label">试卷名称</span>
                    <span class="info-value"><s:property value="paperTitle" /></span>
                </div>
                <div class="info-row">
                    <span class="info-label">试卷总分</span>
                    <span class="info-value"><s:property value="totalScore" /> 分</span>
                </div>
                <div class="info-row">
                    <span class="info-label">你的得分</span>
                    <span class="info-value"><s:property value="score" /> 分</span>
                </div>
                <div class="info-row">
                    <span class="info-label">正确率</span>
                    <span class="info-value"><s:property value="correctRate" />%</span>
                </div>
                <div class="info-row">
                    <span class="info-label">答题用时</span>
                    <span class="info-value"><s:property value="usedTime" /></span>
                </div>
                <div class="info-row">
                    <span class="info-label">正确题数</span>
                    <span class="info-value"><s:property value="correctCount" /> / <s:property value="totalCount" /></span>
                </div>
            </div>
            
            <div style="margin-top: 30px;">
                <a href="<s:url action='list' namespace='/exam' />" class="btn-back">返回考试列表</a>
                <a href="<s:url action='detail' namespace='/score' />?examId=<s:property value='examId' />" class="btn-review">查看详情</a>
            </div>
        </div>
    </div>
</body>
</html>