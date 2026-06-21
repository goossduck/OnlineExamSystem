<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="s" uri="/struts-tags" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>我的成绩</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: 'Microsoft YaHei', sans-serif; background: #f5f7fa; }
        .header { background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); color: white; padding: 20px 30px; display: flex; justify-content: space-between; align-items: center; }
        .header h1 { font-size: 22px; }
        .nav-links a { color: white; margin-left: 20px; text-decoration: none; }
        .main-content { padding: 30px; }
        .score-card { background: white; border-radius: 12px; padding: 25px; box-shadow: 0 2px 10px rgba(0,0,0,0.08); margin-bottom: 20px; }
        .score-card h3 { color: #333; margin-bottom: 15px; font-size: 18px; }
        .score-info { display: flex; gap: 40px; }
        .score-item { display: flex; flex-direction: column; }
        .score-item .label { color: #666; font-size: 14px; margin-bottom: 5px; }
        .score-item .value { font-size: 24px; font-weight: bold; color: #667eea; }
        .score-detail { margin-top: 20px; padding-top: 20px; border-top: 1px solid #eee; }
        .score-detail h4 { margin-bottom: 15px; color: #555; }
        .detail-grid { display: grid; grid-template-columns: repeat(4, 1fr); gap: 20px; }
        .detail-item { text-align: center; padding: 15px; background: #f8f9fa; border-radius: 8px; }
        .detail-item .score { font-size: 20px; font-weight: bold; }
        .detail-item .label { color: #666; font-size: 12px; margin-top: 5px; }
    </style>
</head>
<body>
    <div class="header">
        <h1>我的成绩</h1>
        <div class="nav-links">
            <a href="<s:url action='dashboard' namespace='/common' />">首页</a>
            <a href="<s:url action='list' namespace='/exam' />">参加考试</a>
        </div>
    </div>
    
    <div class="main-content">
        <s:iterator value="scores">
            <div class="score-card">
                <h3><s:property value="exam.title" /></h3>
                
                <div class="score-info">
                    <div class="score-item">
                        <span class="label">总分</span>
                        <span class="value"><s:property value="totalScore" />分</span>
                    </div>
                    <div class="score-item">
                        <span class="label">正确率</span>
                        <span class="value"><s:property value="accuracy" />%</span>
                    </div>
                    <div class="score-item">
                        <span class="label">考试时间</span>
                        <span class="value"><s:property value="submitTime" /></span>
                    </div>
                    <div class="score-item">
                        <span class="label">状态</span>
                        <span class="value"><s:if test="status == 'graded'">已批改</s:if><s:else>批改中</s:else></span>
                    </div>
                </div>
                
                <div class="score-detail">
                    <h4>题型得分</h4>
                    <div class="detail-grid">
                        <div class="detail-item">
                            <div class="score"><s:property value="singleScore" /></div>
                            <div class="label">单选题</div>
                        </div>
                        <div class="detail-item">
                            <div class="score"><s:property value="multipleScore" /></div>
                            <div class="label">多选题</div>
                        </div>
                        <div class="detail-item">
                            <div class="score"><s:property value="judgmentScore" /></div>
                            <div class="label">判断题</div>
                        </div>
                        <div class="detail-item">
                            <div class="score"><s:property value="fillBlankScore" /></div>
                            <div class="label">填空题</div>
                        </div>
                    </div>
                </div>
            </div>
        </s:iterator>
        
        <s:if test="scores == null || scores.isEmpty()">
            <div style="text-align: center; padding: 50px; background: white; border-radius: 10px;">
                <p style="color: #999; font-size: 16px;">暂无考试成绩</p>
            </div>
        </s:if>
    </div>
</body>
</html>