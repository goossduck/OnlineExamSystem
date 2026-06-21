<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>登录测试</title>
    <style>
        body { font-family: 'Microsoft YaHei', sans-serif; padding: 20px; }
        .test-form { max-width: 400px; margin: 0 auto; padding: 30px; border: 1px solid #ddd; border-radius: 10px; }
        .form-group { margin-bottom: 15px; }
        .form-group label { display: block; margin-bottom: 5px; }
        .form-group input { width: 100%; padding: 8px; border: 1px solid #ddd; border-radius: 5px; }
        .btn { background: #667eea; color: white; padding: 10px 20px; border: none; border-radius: 5px; cursor: pointer; }
        .info { margin-top: 20px; padding: 15px; background: #e7f3ff; border-radius: 5px; }
    </style>
</head>
<body>
    <div class="test-form">
        <h2>🔍 Struts2 Action 映射测试</h2>
        
        <!-- 直接使用HTML表单提交到Struts2 Action -->
        <form action="http://localhost:8081/exam/user/login" method="post">
            <div class="form-group">
                <label>用户名：</label>
                <input type="text" name="username" placeholder="请输入用户名" value="teacher">
            </div>
            <div class="form-group">
                <label>密码：</label>
                <input type="password" name="password" placeholder="请输入密码" value="123456">
            </div>
            <button type="submit" class="btn">提交登录请求</button>
        </form>
        
        <div class="info">
            <h4>📋 请求信息：</h4>
            <p><strong>URL：</strong>http://localhost:8081/exam/user/login</p>
            <p><strong>方法：</strong>POST</p>
            <p><strong>参数：</strong>username=teacher&password=123456</p>
            <p><strong>预期：</strong>成功→跳转到/dashboard，失败→返回登录页</p>
        </div>
    </div>
</body>
</html>