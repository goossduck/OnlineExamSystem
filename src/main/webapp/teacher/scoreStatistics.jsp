<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="s" uri="/struts-tags" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>成绩统计</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 0;
            padding: 20px;
            background-color: #f4f4f4;
        }
        .container {
            max-width: 800px;
            margin: 0 auto;
        }
        h2 {
            text-align: center;
            margin-bottom: 30px;
            color: #333;
        }
        .stats {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 20px;
            margin-bottom: 30px;
        }
        .stat-card {
            background-color: white;
            padding: 20px;
            border-radius: 8px;
            box-shadow: 0 0 10px rgba(0,0,0,0.1);
            text-align: center;
        }
        .stat-card h3 {
            color: #666;
            margin-bottom: 10px;
        }
        .stat-card .value {
            font-size: 32px;
            font-weight: bold;
            color: #4CAF50;
        }
        .btn {
            padding: 10px 20px;
            background-color: #4CAF50;
            color: white;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            text-decoration: none;
            display: inline-block;
            margin-top: 20px;
        }
        .btn:hover {
            background-color: #45a049;
        }
    </style>
</head>
<body>
    <div style="background-color: #333; padding: 15px 20px; margin: 0;">
        <div style="max-width: 1200px; margin: 0 auto; display: flex; justify-content: space-between; align-items: center;">
            <div style="color: white; font-size: 18px; font-weight: bold;">在线考试系统 - 教师端</div>
            <div>
                <a href="<s:url action='list' namespace='/question'/>" style="color: white; text-decoration: none; margin-right: 20px; padding: 5px 10px; border-radius: 4px;">题库管理</a>
                <a href="<s:url action='list' namespace='/paper'/>" style="color: white; text-decoration: none; margin-right: 20px; padding: 5px 10px; border-radius: 4px;">试卷管理</a>
                <a href="<s:url action='teacherList' namespace='/score'/>" style="color: white; text-decoration: none; margin-right: 20px; padding: 5px 10px; background-color: #4CAF50; border-radius: 4px;">成绩管理</a>
                <a href="<s:url action='logout' namespace='/user'/>" style="color: white; text-decoration: none; padding: 5px 10px; border-radius: 4px;">退出登录</a>
            </div>
        </div>
    </div>
    <div class="container">
        <h2>成绩统计</h2>
        
        <div class="stats">
            <div class="stat-card">
                <h3>参考人数</h3>
                <div class="value">${statistics.count}</div>
            </div>
            <div class="stat-card">
                <h3>最高分</h3>
                <div class="value">${statistics.maxScore}</div>
            </div>
            <div class="stat-card">
                <h3>最低分</h3>
                <div class="value">${statistics.minScore}</div>
            </div>
            <div class="stat-card">
                <h3>平均分</h3>
                <div class="value">${statistics.avgScore}</div>
            </div>
            <div class="stat-card">
                <h3>及格率</h3>
                <div class="value">${statistics.passRate}%</div>
            </div>
        </div>
        
        <a href="/paper/list" class="btn">返回</a>
    </div>
</body>
</html>