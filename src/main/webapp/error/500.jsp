<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>错误页面</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: 'Microsoft YaHei', sans-serif; background: #f5f7fa; display: flex; align-items: center; justify-content: center; min-height: 100vh; }
        .error-container { text-align: center; background: white; padding: 60px; border-radius: 15px; box-shadow: 0 10px 40px rgba(0,0,0,0.1); }
        .error-container h1 { font-size: 72px; color: #dc3545; margin-bottom: 20px; }
        .error-container h2 { font-size: 24px; color: #333; margin-bottom: 15px; }
        .error-container p { color: #666; margin-bottom: 30px; }
        .btn { background: #667eea; color: white; padding: 12px 30px; border-radius: 5px; text-decoration: none; font-size: 16px; }
    </style>
</head>
<body>
    <div class="error-container">
        <h1>500</h1>
        <h2>服务器内部错误</h2>
        <p>抱歉，服务器处理请求时发生了错误，请稍后重试。</p>
        <a href="<s:url action='dashboard' namespace='/common' />" class="btn">返回首页</a>
    </div>
</body>
</html>