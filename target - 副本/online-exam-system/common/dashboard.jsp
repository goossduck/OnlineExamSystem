<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="s" uri="/struts-tags" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>在线考试系统 - 首页</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }
        body {
            font-family: 'Microsoft YaHei', sans-serif;
            background: #f5f7fa;
            min-height: 100vh;
        }
        .header {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 20px 30px;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        .header h1 {
            font-size: 24px;
        }
        .user-info {
            display: flex;
            align-items: center;
        }
        .user-info span {
            margin-right: 20px;
        }
        .btn-logout {
            background: rgba(255, 255, 255, 0.2);
            border: 1px solid rgba(255, 255, 255, 0.3);
            color: white;
            padding: 8px 20px;
            border-radius: 20px;
            text-decoration: none;
            transition: background 0.3s;
        }
        .btn-logout:hover {
            background: rgba(255, 255, 255, 0.3);
        }
        .main-content {
            padding: 30px;
        }
        .dashboard-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 20px;
            margin-bottom: 30px;
        }
        .card {
            background: white;
            border-radius: 12px;
            padding: 25px;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.08);
        }
        .card h3 {
            color: #666;
            font-size: 14px;
            margin-bottom: 15px;
        }
        .card .value {
            font-size: 36px;
            font-weight: 700;
            color: #667eea;
        }
        .nav-section {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 20px;
        }
        .nav-card {
            background: white;
            border-radius: 12px;
            padding: 30px;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.08);
            text-align: center;
            cursor: pointer;
            transition: transform 0.3s, box-shadow 0.3s;
            text-decoration: none;
            color: inherit;
        }
        .nav-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.15);
        }
        .nav-card .icon {
            font-size: 48px;
            margin-bottom: 15px;
        }
        .nav-card h3 {
            font-size: 18px;
            color: #333;
            margin-bottom: 8px;
        }
        .nav-card p {
            color: #999;
            font-size: 14px;
        }
        .teacher-nav {
            display: none;
        }
        .student-nav {
            display: none;
        }
        <s:if test="currentUser.isTeacher()">
            .teacher-nav { display: grid; }
        </s:if>
        <s:if test="currentUser.isStudent()">
            .student-nav { display: grid; }
        </s:if>
    </style>
</head>
<body>
    <div class="header">
        <h1>在线考试系统</h1>
        <div class="user-info">
            <span>欢迎, <s:property value="currentUser.name" /></span>
            <span>(<s:property value="currentUser.isTeacher() ? '教师' : '学生'" />)</span>
            <a href="<s:url action='logout' namespace='/user' />" class="btn-logout">退出登录</a>
        </div>
    </div>
    
    <div class="main-content">
        <div class="dashboard-grid">
            <div class="card">
                <h3>我的考试</h3>
                <div class="value">12</div>
            </div>
            <div class="card">
                <h3>已完成</h3>
                <div class="value">8</div>
            </div>
            <div class="card">
                <h3>平均分</h3>
                <div class="value">85</div>
            </div>
            <div class="card">
                <h3>待进行</h3>
                <div class="value">4</div>
            </div>
        </div>
        
        <s:if test="currentUser.isTeacher()">
            <h2 style="margin-bottom: 20px; color: #333;">教师功能</h2>
            <div class="nav-section teacher-nav">
                <a href="<s:url action='list' namespace='/question' />" class="nav-card">
                    <div class="icon">📚</div>
                    <h3>题库管理</h3>
                    <p>管理所有试题</p>
                </a>
                <a href="<s:url action='list' namespace='/paper' />" class="nav-card">
                    <div class="icon">📝</div>
                    <h3>试卷管理</h3>
                    <p>创建和管理试卷</p>
                </a>
                <a href="<s:url action='list' namespace='/exam' />" class="nav-card">
                    <div class="icon">📅</div>
                    <h3>考试管理</h3>
                    <p>发布和管理考试</p>
                </a>
                <a href="<s:url action='teacherList' namespace='/score' />" class="nav-card">
                    <div class="icon">📊</div>
                    <h3>成绩统计</h3>
                    <p>查看学生成绩</p>
                </a>
            </div>
        </s:if>
        
        <s:if test="currentUser.isStudent()">
            <h2 style="margin-bottom: 20px; color: #333;">学生功能</h2>
            <div class="nav-section student-nav">
                <a href="<s:url action='list' namespace='/exam' />" class="nav-card">
                    <div class="icon">📝</div>
                    <h3>参加考试</h3>
                    <p>查看并参加考试</p>
                </a>
                <a href="<s:url action='studentList' namespace='/score' />" class="nav-card">
                    <div class="icon">📊</div>
                    <h3>我的成绩</h3>
                    <p>查看考试成绩</p>
                </a>
            </div>
        </s:if>
    </div>
</body>
</html>