<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="s" uri="/struts-tags" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>成绩查询</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 0;
            padding: 20px;
            background-color: #f4f4f4;
        }
        .header {
            margin-bottom: 20px;
        }
        .header h2 {
            margin: 0;
            color: #333;
        }
        table {
            width: 100%;
            border-collapse: collapse;
            background-color: white;
            border-radius: 8px;
            box-shadow: 0 0 10px rgba(0,0,0,0.1);
        }
        th, td {
            padding: 12px;
            text-align: left;
            border-bottom: 1px solid #ddd;
        }
        th {
            background-color: #4CAF50;
            color: white;
        }
        tr:hover {
            background-color: #f9f9f9;
        }
        .btn {
            padding: 6px 12px;
            background-color: #4CAF50;
            color: white;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            text-decoration: none;
        }
        .btn:hover {
            background-color: #45a049;
        }
        .score {
            font-weight: bold;
            color: #4CAF50;
        }
        .score.fail {
            color: #f44336;
        }
    </style>
</head>
<body>
    <div style="background-color: #333; padding: 15px 20px; margin: -20px -20px 20px -20px;">
        <div style="max-width: 1200px; margin: 0 auto; display: flex; justify-content: space-between; align-items: center;">
            <div style="color: white; font-size: 18px; font-weight: bold;">在线考试系统 - 学生端</div>
            <div>
                <a href="<s:url action='list' namespace='/exam'/>" style="color: white; text-decoration: none; margin-right: 20px; padding: 5px 10px; border-radius: 4px;">考试列表</a>
                <a href="<s:url action='list' namespace='/score'/>" style="color: white; text-decoration: none; margin-right: 20px; padding: 5px 10px; background-color: #4CAF50; border-radius: 4px;">成绩查询</a>
                <a href="<s:url action='viewProfile' namespace='/user'/>" style="color: white; text-decoration: none; margin-right: 20px; padding: 5px 10px; border-radius: 4px;">个人信息</a>
                <a href="<s:url action='logout' namespace='/user'/>" style="color: white; text-decoration: none; padding: 5px 10px; border-radius: 4px;">退出登录</a>
            </div>
        </div>
    </div>
    <div class="header">
        <h2>成绩查询</h2>
    </div>
    
    <table>
        <thead>
            <tr>
                <th>考试名称</th>
                <th>开始时间</th>
                <th>提交时间</th>
                <th>成绩</th>
                <th>状态</th>
                <th>操作</th>
            </tr>
        </thead>
        <tbody>
            <s:iterator value="scores">
                <tr>
                    <td>${paper.paperName}</td>
                    <td>${startTime}</td>
                    <td>${submitTime}</td>
                    <td>
                        <span class="score <s:if test='score < 60'>fail</s:if>">${score}</span>
                    </td>
                    <td>${statusName}</td>
                    <td>
                        <a href="/score/detail?examRecordId=${id}" class="btn">查看详情</a>
                    </td>
                </tr>
            </s:iterator>
        </tbody>
    </table>
    
    <s:if test="scores == null || scores.isEmpty()">
        <div style="text-align: center; padding: 50px; background-color: white; border-radius: 8px; margin-top: 20px;">
            <p>暂无考试成绩</p>
        </div>
    </s:if>
</body>
</html>