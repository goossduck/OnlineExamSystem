<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="s" uri="/struts-tags" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>成绩详情</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: 'Microsoft YaHei', sans-serif; background: #f5f7fa; }
        .header { background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); color: white; padding: 20px 30px; }
        .header h1 { font-size: 22px; }
        .main-content { padding: 30px; max-width: 1000px; margin: 0 auto; }
        .info-panel { background: white; border-radius: 12px; padding: 25px; box-shadow: 0 2px 10px rgba(0,0,0,0.08); margin-bottom: 30px; }
        .info-row { display: flex; margin-bottom: 15px; }
        .info-label { width: 120px; font-weight: 500; color: #666; }
        .info-value { flex: 1; color: #333; }
        .question-section { background: white; border-radius: 12px; padding: 25px; box-shadow: 0 2px 10px rgba(0,0,0,0.08); }
        .question-item { padding: 20px; border-bottom: 1px solid #eee; }
        .question-item:last-child { border-bottom: none; }
        .question-header { display: flex; justify-content: space-between; margin-bottom: 10px; }
        .question-type { background: #667eea; color: white; padding: 4px 12px; border-radius: 20px; font-size: 12px; }
        .question-score { color: #f59e0b; font-weight: 600; }
        .question-content { margin-bottom: 10px; line-height: 1.6; }
        .answer-info { display: flex; gap: 30px; margin-top: 15px; padding: 15px; background: #f8f9fa; border-radius: 8px; }
        .user-answer { color: #6b7280; }
        .correct-answer { color: #059669; }
        .wrong-answer { color: #ef4444; }
        .btn-back { background: #6c757d; color: white; padding: 10px 25px; border: none; border-radius: 5px; cursor: pointer; font-size: 14px; margin-top: 20px; }
        .score-badge { background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); color: white; padding: 15px 30px; border-radius: 10px; display: inline-block; margin-bottom: 20px; }
        .score-value { font-size: 36px; font-weight: bold; }
    </style>
</head>
<body>
    <div class="header">
        <h1>成绩详情</h1>
    </div>
    
    <div class="main-content">
        <div class="info-panel">
            <div style="margin-bottom: 20px;">
                <div class="score-badge">
                    <div class="score-value"><s:property value="examScore.score" /></div>
                    <div style="font-size: 14px; opacity: 0.9;">得分</div>
                </div>
            </div>
            
            <div class="info-row">
                <span class="info-label">试卷名称：</span>
                <span class="info-value"><s:property value="examScore.paper.title" /></span>
            </div>
            <div class="info-row">
                <span class="info-label">考试用户：</span>
                <span class="info-value"><s:property value="examScore.user.username" /></span>
            </div>
            <div class="info-row">
                <span class="info-label">考试时间：</span>
                <span class="info-value"><s:property value="examScore.examTime" /></span>
            </div>
            <div class="info-row">
                <span class="info-label">答题用时：</span>
                <span class="info-value"><s:property value="examScore.usedTime" /></span>
            </div>
            <div class="info-row">
                <span class="info-label">试卷总分：</span>
                <span class="info-value"><s:property value="examScore.totalScore" /> 分</span>
            </div>
            <div class="info-row">
                <span class="info-label">正确率：</span>
                <span class="info-value"><s:property value="correctRate" />%</span>
            </div>
        </div>
        
        <div class="question-section">
            <h3 style="margin-bottom: 20px; color: #333;">答题详情</h3>
            
            <s:if test="examAnswers != null && examAnswers.size() > 0">
                <s:iterator value="examAnswers" var="answer" status="stat">
                    <div class="question-item">
                        <div class="question-header">
                            <span class="question-type"><s:property value="answer.question.questionTypeDesc" /></span>
                            <span class="question-score">第 <s:property value="stat.index + 1" /> 题，<s:property value="answer.question.score" /> 分</span>
                        </div>
                        <div class="question-content">
                            <s:property value="answer.question.content" />
                        </div>
                        <div class="answer-info">
                            <div>
                                <div style="font-size: 12px; color: #999; margin-bottom: 5px;">你的答案</div>
                                <div class="<s:if test="answer.isCorrect">correct-answer</s:if><s:else>wrong-answer</s:else>">
                                    <s:property value="answer.userAnswer" default="未作答" />
                                </div>
                            </div>
                            <div>
                                <div style="font-size: 12px; color: #999; margin-bottom: 5px;">正确答案</div>
                                <div class="correct-answer">
                                    <s:property value="answer.question.answer" />
                                </div>
                            </div>
                            <div>
                                <div style="font-size: 12px; color: #999; margin-bottom: 5px;">得分</div>
                                <div class="<s:if test="answer.isCorrect">correct-answer</s:if><s:else>wrong-answer</s:else>">
                                    <s:property value="answer.score" /> 分
                                </div>
                            </div>
                        </div>
                        <s:if test="answer.question.analysis != null && !answer.question.analysis.isEmpty()">
                            <div style="margin-top: 15px; padding: 15px; background: #fffbeb; border-radius: 8px;">
                                <div style="font-size: 12px; color: #92400e; margin-bottom: 5px;">解析</div>
                                <div style="color: #78350f;"><s:property value="answer.question.analysis" /></div>
                            </div>
                        </s:if>
                    </div>
                </s:iterator>
            </s:if>
            <s:else>
                <p style="text-align: center; color: #999; padding: 40px;">暂无答题记录</p>
            </s:else>
            
            <button class="btn-back" onclick="window.location.href='<s:url action='teacherList' namespace='/score' />'">返回列表</button>
        </div>
    </div>
</body>
</html>