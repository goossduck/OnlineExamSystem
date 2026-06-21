<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="s" uri="/struts-tags" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>个人信息</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f4f4f4;
            margin: 0;
            padding: 20px;
        }
        .container {
            max-width: 500px;
            margin: 0 auto;
            background-color: white;
            padding: 40px;
            border-radius: 8px;
            box-shadow: 0 0 10px rgba(0,0,0,0.1);
            margin-top: 50px;
        }
        h2 {
            text-align: center;
            margin-bottom: 30px;
            color: #333;
        }
        .info-item {
            margin-bottom: 20px;
            padding-bottom: 15px;
            border-bottom: 1px solid #eee;
        }
        .info-item label {
            display: block;
            margin-bottom: 5px;
            color: #666;
            font-weight: bold;
        }
        .info-item span {
            color: #333;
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
    <div class="container">
        <h2>个人信息</h2>
        
        <div class="info-item">
            <label>用户名</label>
            <span>${user.username}</span>
        </div>
        
        <div class="info-item">
            <label>姓名</label>
            <span>${user.name}</span>
        </div>
        
        <div class="info-item">
            <label>角色</label>
            <span>${user.role == 'student' ? '学生' : '教师'}</span>
        </div>
        
        <div class="info-item">
            <label>邮箱</label>
            <span>${user.email != null ? user.email : '未设置'}</span>
        </div>
        
        <div class="info-item">
            <label>注册时间</label>
            <span>${user.createTime}</span>
        </div>
        
        <a href="/user/changePassword" class="btn">修改密码</a>
        <a href="/exam/list" class="btn" style="margin-left: 10px;">返回首页</a>
    </div>
</body>
</html>