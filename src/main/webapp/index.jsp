<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="s" uri="/struts-tags" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>在线考试系统 - 首页</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 0;
            padding: 0;
            background-color: #f4f4f4;
        }
        .header {
            background-color: #4CAF50;
            color: white;
            padding: 15px 20px;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        .header h1 {
            margin: 0;
            font-size: 24px;
        }
        .header-right {
            display: flex;
            align-items: center;
        }
        .header-right span {
            margin-right: 20px;
        }
        .header-right a {
            color: white;
            text-decoration: none;
            padding: 8px 15px;
            background-color: rgba(255,255,255,0.2);
            border-radius: 4px;
        }
        .header-right a:hover {
            background-color: rgba(255,255,255,0.3);
        }
        .nav {
            background-color: #333;
            padding: 10px;
        }
        .nav a {
            color: white;
            text-decoration: none;
            padding: 10px 20px;
            display: inline-block;
        }
        .nav a:hover {
            background-color: #555;
        }
        .content {
            padding: 20px;
        }
        .welcome {
            background-color: white;
            padding: 30px;
            border-radius: 8px;
            box-shadow: 0 0 10px rgba(0,0,0,0.1);
            margin-top: 20px;
        }
        .welcome h2 {
            color: #333;
            margin-bottom: 15px;
        }
        .welcome p {
            color: #666;
            line-height: 1.6;
        }
        .features {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 20px;
            margin-top: 30px;
        }
        .feature {
            background-color: white;
            padding: 20px;
            border-radius: 8px;
            box-shadow: 0 0 10px rgba(0,0,0,0.1);
        }
        .feature h3 {
            color: #4CAF50;
            margin-bottom: 10px;
        }
        .feature p {
            color: #666;
        }
    </style>
</head>
<body>
    <div class="header">
        <h1>在线考试系统</h1>
        <div class="header-right">
            <span>欢迎, ${session.user.name}</span>
            <a href="user/logout">退出登录</a>
        </div>
    </div>
    
    <div class="nav">
        <s:if test="session.role == 'teacher'">
            <a href="question/list">题库管理</a>
            <a href="paper/list">试卷管理</a>
            <a href="score/statistics">成绩统计</a>
            <a href="score/teacherList">成绩列表</a>
            <a href="user/changePassword">修改密码</a>
        </s:if>
        <s:else>
            <a href="exam/list">考试列表</a>
            <a href="score/list">成绩查询</a>
            <a href="user/viewProfile">个人信息</a>
            <a href="user/changePassword">修改密码</a>
        </s:else>
    </div>
    
    <div class="content">
        <div class="welcome">
            <h2>欢迎使用在线考试系统</h2>
            <p>这是一个基于 Struts2 + Hibernate 框架开发的在线考试系统。系统支持教师进行题库管理、组卷和发布考试，学生可以在线答题并查看成绩。</p>
        </div>
        
        <div class="features">
            <s:if test="session.role == 'teacher'">
                <div class="feature">
                    <h3>题库管理</h3>
                    <p>支持单选题、多选题、判断题、填空题四种题型，可按科目、知识点、题型、难度进行分类管理。</p>
                </div>
                <div class="feature">
                    <h3>试卷管理</h3>
                    <p>支持手动组卷和随机组卷，可设置考试时间、考试时长等参数。</p>
                </div>
                <div class="feature">
                    <h3>成绩统计</h3>
                    <p>自动评分，统计最高分、最低分、平均分、及格率等数据。</p>
                </div>
            </s:if>
            <s:else>
                <div class="feature">
                    <h3>在线考试</h3>
                    <p>查看可参加的考试列表，在线答题，支持倒计时和自动交卷。</p>
                </div>
                <div class="feature">
                    <h3>成绩查询</h3>
                    <p>查看考试成绩和答题详情，了解自己的学习情况。</p>
                </div>
                <div class="feature">
                    <h3>个人信息</h3>
                    <p>查看和管理个人信息，修改登录密码。</p>
                </div>
            </s:else>
        </div>
    </div>
</body>
</html>