<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="s" uri="/struts-tags" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>系统错误</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: 'Microsoft YaHei', sans-serif; background: #f5f7fa; display: flex; align-items: center; justify-content: center; min-height: 100vh; }
        .error-container { text-align: center; background: white; padding: 60px; border-radius: 15px; box-shadow: 0 10px 40px rgba(0,0,0,0.1); }
        .error-container h1 { font-size: 48px; color: #dc3545; margin-bottom: 20px; }
        .error-container h2 { font-size: 20px; color: #333; margin-bottom: 15px; }
        .error-container p { color: #666; margin-bottom: 30px; }
        .btn { background: #667eea; color: white; padding: 12px 30px; border-radius: 5px; text-decoration: none; font-size: 16px; }
    </style>
</head>
<body>
    <div class="error-container">
        <h1>⚠️</h1>
        <h2>系统错误</h2>
        <p>抱歉，系统处理请求时发生了错误。</p>
        <s:if test="hasActionErrors()">
            <p style="color: #dc3545;"><s:actionerror /></p>
        </s:if>
        <a href="<s:url action='dashboard' namespace='/common' />" class="btn">返回首页</a>
    </div>
</body>
</html>