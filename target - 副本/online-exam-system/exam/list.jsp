<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="s" uri="/struts-tags" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>考试列表</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: 'Microsoft YaHei', sans-serif; background: #f5f7fa; }
        .header { background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); color: white; padding: 20px 30px; display: flex; justify-content: space-between; align-items: center; }
        .header h1 { font-size: 22px; }
        .nav-links a { color: white; margin-left: 20px; text-decoration: none; }
        .main-content { padding: 30px; }
        .exam-grid { display: grid; grid-template-columns: repeat(auto-fit, minmax(300px, 1fr)); gap: 20px; }
        .exam-card { background: white; border-radius: 12px; padding: 25px; box-shadow: 0 2px 10px rgba(0,0,0,0.08); }
        .exam-card h3 { color: #333; margin-bottom: 15px; font-size: 18px; }
        .exam-card p { color: #666; margin-bottom: 10px; font-size: 14px; }
        .exam-card .status { display: inline-block; padding: 5px 12px; border-radius: 20px; font-size: 12px; margin-bottom: 15px; }
        .status-ongoing { background: #d4edda; color: #155724; }
        .status-not-started { background: #fff3cd; color: #856404; }
        .status-finished { background: #e9ecef; color: #495057; }
        .btn-start { background: #667eea; color: white; padding: 10px 25px; border-radius: 5px; text-decoration: none; display: inline-block; margin-top: 15px; }
        .btn-start:disabled { background: #ccc; cursor: not-allowed; }
    </style>
</head>
<body>
    <div class="header">
        <h1>考试列表</h1>
        <div class="nav-links">
            <a href="<s:url action='dashboard' namespace='/common' />">首页</a>
        </div>
    </div>
    
    <div class="main-content">
        <h2 style="margin-bottom: 20px; color: #333;">我的考试</h2>
        
        <div class="exam-grid">
            <s:iterator value="exams">
                <div class="exam-card">
                    <h3><s:property value="title" /></h3>
                    <p><strong>科目：</strong><s:property value="paper.subject" /></p>
                    <p><strong>开始时间：</strong><s:property value="startTime" /></p>
                    <p><strong>考试时长：</strong><s:property value="duration" />分钟</p>
                    <p><strong>总分：</strong><s:property value="paper.totalScore" />分</p>
                    <p><strong>题目数：</strong><s:property value="paper.questionCount" />题</p>
                    
                    <span class="status status-<s:property value='status' />">
                        <s:if test="status == 'ongoing'">进行中</s:if>
                        <s:if test="status == 'not_started'">未开始</s:if>
                        <s:if test="status == 'finished'">已结束</s:if>
                    </span>
                    
                    <s:if test="status == 'ongoing'">
                        <a href="<s:url action='start' namespace='/exam' />?id=<s:property value='id' />" class="btn-start">进入考试</a>
                    </s:if>
                    <s:if test="status == 'not_started'">
                        <span style="color: #999;">考试尚未开始</span>
                    </s:if>
                    <s:if test="status == 'finished'">
                        <a href="<s:url action='studentList' namespace='/score' />" class="btn-start">查看成绩</a>
                    </s:if>
                </div>
            </s:iterator>
        </div>
        
        <s:if test="exams == null || exams.isEmpty()">
            <div style="text-align: center; padding: 50px; background: white; border-radius: 10px;">
                <p style="color: #999; font-size: 16px;">暂无考试</p>
            </div>
        </s:if>
    </div>
</body>
</html>