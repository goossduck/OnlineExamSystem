<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="s" uri="/struts-tags" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>考试列表</title>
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
        .btn-disabled {
            background-color: #ccc;
            cursor: not-allowed;
        }
    </style>
</head>
<body>
    <div style="background-color: #333; padding: 15px 20px; margin: -20px -20px 20px -20px;">
        <div style="max-width: 1200px; margin: 0 auto; display: flex; justify-content: space-between; align-items: center;">
            <div style="color: white; font-size: 18px; font-weight: bold;">在线考试系统 - 学生端</div>
            <div>
                <a href="<s:url action='list' namespace='/exam'/>" style="color: white; text-decoration: none; margin-right: 20px; padding: 5px 10px; background-color: #4CAF50; border-radius: 4px;">考试列表</a>
                <a href="<s:url action='list' namespace='/score'/>" style="color: white; text-decoration: none; margin-right: 20px; padding: 5px 10px; border-radius: 4px;">成绩查询</a>
                <a href="<s:url action='viewProfile' namespace='/user'/>" style="color: white; text-decoration: none; margin-right: 20px; padding: 5px 10px; border-radius: 4px;">个人信息</a>
                <a href="<s:url action='logout' namespace='/user'/>" style="color: white; text-decoration: none; padding: 5px 10px; border-radius: 4px;">退出登录</a>
            </div>
        </div>
    </div>
    <div class="header">
        <h2>考试列表</h2>
    </div>
    
    <table>
        <thead>
            <tr>
                <th>考试名称</th>
                <th>开始时间</th>
                <th>结束时间</th>
                <th>考试时长</th>
                <th>总分</th>
                <th>操作</th>
            </tr>
        </thead>
        <tbody>
            <s:iterator value="papers">
                <tr>
                    <td><s:property value="paperName" /></td>
                    <td><s:property value="startTime" /></td>
                    <td><s:property value="endTime" /></td>
                    <td><s:property value="duration" /> 分钟</td>
                    <td><s:property value="totalScore" /></td>
                    <td>
                        <a href="<s:url action='start' namespace='/exam'/>?paperId=<s:property value='id'/>" class="btn">进入考试</a>
                    </td>
                </tr>
            </s:iterator>
        </tbody>
    </table>
    
    <s:if test="papers == null || papers.isEmpty()">
        <div style="text-align: center; padding: 50px; background-color: white; border-radius: 8px; margin-top: 20px;">
            <p>暂无可用的考试</p>
        </div>
    </s:if>
</body>
</html>