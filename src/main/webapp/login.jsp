<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>在线考试系统 - 登录</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body {
            font-family: 'Microsoft YaHei', 'PingFang SC', sans-serif;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 20px;
        }
        .login-container {
            background: white;
            border-radius: 16px;
            box-shadow: 0 25px 80px rgba(0,0,0,0.15);
            padding: 48px 40px;
            width: 100%;
            max-width: 420px;
            position: relative;
        }
        .login-header { text-align: center; margin-bottom: 36px; }
        .login-header h1 { color: #2c3e50; font-size: 32px; font-weight: 700; margin-bottom: 8px; }
        .login-header p { color: #7f8c8d; font-size: 14px; }
        .form-group { margin-bottom: 24px; }
        .form-group label { display: block; margin-bottom: 8px; color: #34495e; font-weight: 600; font-size: 14px; }
        .form-group .input-wrapper { position: relative; }
        .form-group input[type="text"],
        .form-group input[type="password"] {
            width: 100%;
            padding: 14px 16px 14px 44px;
            border: 2px solid #e8ecf0;
            border-radius: 10px;
            font-size: 16px;
            color: #2c3e50;
            background: #fafbfc;
            transition: all 0.3s ease;
            outline: none;
        }
        .form-group input:focus { border-color: #667eea; background: white; box-shadow: 0 0 0 3px rgba(102,126,234,0.1); }
        .form-group input.error { border-color: #fc8181; background: #fff5f5; }
        .form-group .icon { position: absolute; left: 14px; top: 50%; transform: translateY(-50%); font-size: 18px; color: #a0aec0; }
        .form-group .error-text { color: #c53030; font-size: 12px; margin-top: 6px; display: none; }
        .form-group.has-error .error-text { display: block; }
        .form-options { display: flex; justify-content: space-between; align-items: center; margin-bottom: 28px; font-size: 13px; }
        .form-options label { display: flex; align-items: center; cursor: pointer; color: #5a6672; font-weight: normal; }
        .form-options input[type="checkbox"] { width: 16px; height: 16px; margin-right: 8px; accent-color: #667eea; }
        .btn {
            width: 100%;
            padding: 14px;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            border: none;
            border-radius: 10px;
            font-size: 16px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
            position: relative;
            overflow: hidden;
        }
        .btn:hover:not(:disabled) { transform: translateY(-2px); box-shadow: 0 12px 30px rgba(102,126,234,0.4); }
        .btn:disabled { opacity: 0.6; cursor: not-allowed; }
        .btn .loading {
            display: none;
            position: absolute;
            left: 50%;
            top: 50%;
            transform: translate(-50%, -50%);
        }
        .btn.loading .btn-text { display: none; }
        .btn.loading .loading { display: block; }
        .error-message {
            background: #fff5f5;
            color: #c53030;
            padding: 12px 16px;
            border-radius: 8px;
            margin-bottom: 24px;
            text-align: center;
            font-size: 14px;
            border-left: 4px solid #fc8181;
            display: none;
        }
        .error-message.show { display: block; }
        .success-message {
            background: #f0fff4;
            color: #22543d;
            padding: 12px 16px;
            border-radius: 8px;
            margin-bottom: 24px;
            text-align: center;
            font-size: 14px;
            border-left: 4px solid #68d391;
            display: none;
        }
        .success-message.show { display: block; }
        .footer-info {
            margin-top: 28px;
            text-align: center;
            padding-top: 20px;
            border-top: 1px solid #f0f0f0;
        }
        .footer-info p { color: #9ca3af; font-size: 13px; margin-bottom: 8px; }
        .footer-info .credentials { background: #f8fafc; padding: 12px 16px; border-radius: 8px; font-size: 12px; color: #64748b; }
        .footer-info .credentials span { display: block; margin-bottom: 4px; }
        .footer-info .credentials span:last-child { margin-bottom: 0; }
    </style>
</head>
<body>
    <div class="login-container">
        <div class="login-header">
            <h1>在线考试系统</h1>
            <p>请登录您的账号</p>
        </div>
        
        <div class="error-message" id="errorMessage"></div>
        <div class="success-message" id="successMessage"></div>
        
        <form action="${pageContext.request.contextPath}/user/login.action" method="post" id="loginForm">
            <input type="hidden" name="redirectUrl" id="redirectUrl" value="" />
            
            <div class="form-group" id="usernameGroup">
                <label for="username">用户名</label>
                <div class="input-wrapper">
                    <span class="icon">&#128100;</span>
                    <input type="text" name="username" id="username" placeholder="请输入用户名" />
                </div>
                <div class="error-text" id="usernameError"></div>
            </div>
            
            <div class="form-group" id="passwordGroup">
                <label for="password">密码</label>
                <div class="input-wrapper">
                    <span class="icon">&#128274;</span>
                    <input type="password" name="password" id="password" placeholder="请输入密码" />
                </div>
                <div class="error-text" id="passwordError"></div>
            </div>
            
            <div class="form-options">
                <label><input type="checkbox" name="rememberMe" /> 记住我</label>
                <a href="javascript:void(0);" onclick="showForgotPassword()">忘记密码？</a>
            </div>
            
            <button type="submit" class="btn" id="loginBtn">
                <span class="btn-text">登 录</span>
                <span class="loading">
                    <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                        <circle cx="12" cy="12" r="10"></circle>
                        <path d="M12 6v6l4 2"></path>
                    </svg>
                </span>
            </button>
        </form>
        
        <div class="footer-info">
            <p>测试账户信息</p>
            <div class="credentials">
                <span>教师账号：teacher / 123456</span>
                <span>学生账号：student / 123456</span>
            </div>
        </div>
    </div>

    <script>
        function validateForm() {
            var isValid = true;
            
            // 重置错误状态
            document.getElementById('usernameGroup').classList.remove('has-error');
            document.getElementById('passwordGroup').classList.remove('has-error');
            document.getElementById('usernameError').textContent = '';
            document.getElementById('passwordError').textContent = '';
            document.getElementById('errorMessage').classList.remove('show');
            
            var username = document.getElementById('username').value.trim();
            var password = document.getElementById('password').value;
            
            // 用户名验证
            if (!username) {
                document.getElementById('usernameGroup').classList.add('has-error');
                document.getElementById('usernameError').textContent = '请输入用户名';
                isValid = false;
            } else if (username.length < 3 || username.length > 20) {
                document.getElementById('usernameGroup').classList.add('has-error');
                document.getElementById('usernameError').textContent = '用户名长度应在3-20个字符之间';
                isValid = false;
            } else if (!/^[a-zA-Z0-9_]+$/.test(username)) {
                document.getElementById('usernameGroup').classList.add('has-error');
                document.getElementById('usernameError').textContent = '用户名只能包含字母、数字和下划线';
                isValid = false;
            }
            
            // 密码验证
            if (!password) {
                document.getElementById('passwordGroup').classList.add('has-error');
                document.getElementById('passwordError').textContent = '请输入密码';
                isValid = false;
            } else if (password.length < 6) {
                document.getElementById('passwordGroup').classList.add('has-error');
                document.getElementById('passwordError').textContent = '密码长度至少为6个字符';
                isValid = false;
            }
            
            return isValid;
        }
        
        function showLoading() {
            document.getElementById('loginBtn').classList.add('loading');
            document.getElementById('loginBtn').disabled = true;
        }
        
        function hideLoading() {
            document.getElementById('loginBtn').classList.remove('loading');
            document.getElementById('loginBtn').disabled = false;
        }
        
        function showForgotPassword() {
            alert('请联系管理员重置密码，联系邮箱：admin@example.com');
        }
        
        // 检查URL参数中是否有错误消息
        function checkUrlParams() {
            var urlParams = new URLSearchParams(window.location.search);
            var error = urlParams.get('error');
            var message = urlParams.get('message');
            
            if (error || message) {
                var errorDiv = document.getElementById('errorMessage');
                errorDiv.textContent = decodeURIComponent(message || '登录失败，请重试');
                errorDiv.classList.add('show');
            }
        }
        
        document.addEventListener('DOMContentLoaded', function() {
            var loginForm = document.getElementById('loginForm');
            
            checkUrlParams();
            
            loginForm.addEventListener('submit', function(e) {
                if (!validateForm()) {
                    e.preventDefault();
                    return;
                }
                
                showLoading();
                // 表单将正常提交
            });
            
            document.getElementById('username').focus();
            
            // 回车键提交
            document.getElementById('password').addEventListener('keydown', function(e) {
                if (e.key === 'Enter') {
                    loginForm.dispatchEvent(new Event('submit'));
                }
            });
        });
    </script>
</body>
</html>