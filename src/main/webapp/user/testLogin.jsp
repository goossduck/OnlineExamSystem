<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="s" uri="/struts-tags" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>登录测试页面</title>
    <style>
        body { font-family: 'Microsoft YaHei', sans-serif; padding: 20px; }
        .test-form { max-width: 400px; margin: 0 auto; padding: 30px; border: 1px solid #ddd; border-radius: 10px; }
        .form-group { margin-bottom: 15px; }
        .form-group label { display: block; margin-bottom: 5px; }
        .form-group input { width: 100%; padding: 8px; border: 1px solid #ddd; border-radius: 5px; }
        .btn { background: #667eea; color: white; padding: 10px 20px; border: none; border-radius: 5px; cursor: pointer; }
        .result { margin-top: 20px; padding: 15px; border-radius: 5px; }
        .success { background: #d4edda; color: #155724; }
        .error { background: #f8d7da; color: #721c24; }
    </style>
</head>
<body>
    <div class="test-form">
        <h2>🔍 Struts2 登录映射测试</h2>
        
        <s:form action="login" namespace="/user" method="post">
            <div class="form-group">
                <label>用户名：</label>
                <input type="text" name="username" placeholder="请输入用户名" value="teacher">
            </div>
            <div class="form-group">
                <label>密码：</label>
                <input type="password" name="password" placeholder="请输入密码" value="123456">
            </div>
            <button type="submit" class="btn">测试登录</button>
        </s:form>
        
        <div style="margin-top: 30px; padding-top: 20px; border-top: 1px solid #ddd;">
            <h3>📋 测试说明</h3>
            <ul>
                <li><strong>预期结果：</strong>登录成功后跳转到首页</li>
                <li><strong>测试账号：</strong>teacher / 123456</li>
                <li><strong>Action路径：</strong>/user/login</li>
                <li><strong>映射文件：</strong>struts.xml → UserAction.login()</li>
            </ul>
        </div>
    </div>
</body>
</html>