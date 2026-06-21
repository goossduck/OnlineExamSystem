<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="s" uri="/struts-tags" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>题库管理</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 0;
            padding: 20px;
            background-color: #f4f4f4;
        }
        .header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 20px;
        }
        .header h2 {
            margin: 0;
            color: #333;
        }
        .btn {
            padding: 8px 15px;
            background-color: #4CAF50;
            color: white;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            text-decoration: none;
            display: inline-block;
        }
        .btn:hover {
            background-color: #45a049;
        }
        .btn-danger {
            background-color: #f44336;
        }
        .btn-danger:hover {
            background-color: #d32f2f;
        }
        .filter {
            background-color: white;
            padding: 20px;
            border-radius: 8px;
            box-shadow: 0 0 10px rgba(0,0,0,0.1);
            margin-bottom: 20px;
        }
        .filter label {
            margin-right: 10px;
            color: #666;
        }
        .filter select, .filter input {
            padding: 5px;
            border: 1px solid #ddd;
            border-radius: 4px;
            margin-right: 15px;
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
        .type-badge {
            padding: 3px 8px;
            border-radius: 4px;
            font-size: 12px;
            color: white;
        }
        .type-1 { background-color: #2196F3; }
        .type-2 { background-color: #FF9800; }
        .type-3 { background-color: #9C27B0; }
        .type-4 { background-color: #00BCD4; }
    </style>
</head>
<body>
    <div style="background-color: #333; padding: 15px 20px; margin: -20px -20px 20px -20px;">
        <div style="max-width: 1200px; margin: 0 auto; display: flex; justify-content: space-between; align-items: center;">
            <div style="color: white; font-size: 18px; font-weight: bold;">在线考试系统 - 教师端</div>
            <div>
                <a href="<s:url action='list' namespace='/question'/>" style="color: white; text-decoration: none; margin-right: 20px; padding: 5px 10px; background-color: #4CAF50; border-radius: 4px;">题库管理</a>
                <a href="<s:url action='list' namespace='/paper'/>" style="color: white; text-decoration: none; margin-right: 20px; padding: 5px 10px; border-radius: 4px;">试卷管理</a>
                <a href="<s:url action='teacherList' namespace='/score'/>" style="color: white; text-decoration: none; margin-right: 20px; padding: 5px 10px; border-radius: 4px;">成绩管理</a>
                <a href="<s:url action='logout' namespace='/user'/>" style="color: white; text-decoration: none; padding: 5px 10px; border-radius: 4px;">退出登录</a>
            </div>
        </div>
    </div>
    <div class="header">
        <h2>题库管理</h2>
        <a href="<s:url action='add' namespace='/question'/>" class="btn">添加试题</a>
    </div>
    
    <div class="filter">
        <form action="<s:url action='list' namespace='/question'/>" method="get">
            <label>题型:</label>
            <select name="type">
                <option value="">全部</option>
                <option value="1">单选题</option>
                <option value="2">多选题</option>
                <option value="3">判断题</option>
                <option value="4">填空题</option>
            </select>
            <label>难度:</label>
            <select name="difficulty">
                <option value="">全部</option>
                <option value="easy">简单</option>
                <option value="medium">中等</option>
                <option value="hard">困难</option>
            </select>
            <label>科目:</label>
            <select name="subject">
                <option value="">全部</option>
                <s:iterator value="subjects">
                    <option value="<s:property/>"><s:property/></option>
                </s:iterator>
            </select>
            <label>知识点:</label>
            <input type="text" name="knowledge" placeholder="请输入知识点" />
            <button type="submit" class="btn">查询</button>
        </form>
    </div>
    
    <table>
        <thead>
            <tr>
                <th>题目内容</th>
                <th>题型</th>
                <th>科目</th>
                <th>知识点</th>
                <th>难度</th>
                <th>分值</th>
                <th>操作</th>
            </tr>
        </thead>
        <tbody>
            <s:iterator value="questions">
                <tr>
                    <td><s:property value="title" /></td>
                    <td><span class="type-badge type-${type}">${typeName}</span></td>
                    <td><s:property value="subject" /></td>
                    <td><s:property value="knowledge" /></td>
                    <td><s:property value="difficultyName" /></td>
                    <td><s:property value="score" /></td>
                    <td>
                        <a href="<s:url action='edit' namespace='/question'/>?id=<s:property value='id'/>" class="btn" style="padding:4px 10px;">编辑</a>
                        <a href="<s:url action='delete' namespace='/question'/>?id=<s:property value='id'/>" class="btn btn-danger" style="padding:4px 10px;" onclick="return confirm('确定要删除这道试题吗？');">删除</a>
                    </td>
                </tr>
            </s:iterator>
        </tbody>
    </table>
</body>
</html>