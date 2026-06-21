package com.exam.action;

import com.exam.entity.User;
import com.exam.service.UserService;
import com.exam.service.impl.UserServiceImpl;
import com.opensymphony.xwork2.ActionContext;
import com.opensymphony.xwork2.ActionSupport;

import java.util.Map;
import java.util.UUID;

public class UserAction extends ActionSupport {
    private UserService userService = new UserServiceImpl();

    private String username;
    private String password;
    private String oldPassword;
    private String newPassword;
    private String message;
    private User user;
    private String redirectUrl;
    private String csrfToken;

    public String login() {
        Map<String, Object> session = ActionContext.getContext().getSession();
        
        try {
            // 输入验证
            if (username == null || username.trim().isEmpty()) {
                message = "请输入用户名";
                return ERROR;
            }
            if (password == null || password.isEmpty()) {
                message = "请输入密码";
                return ERROR;
            }
            
            // CSRF验证（可选，因为登录页面是公开访问的）
            // 生成CSRF token用于后续请求
            String token = UUID.randomUUID().toString();
            session.put("csrfToken", token);
            
            // 调用登录服务
            User u = userService.login(username, password);
            
            // 登录成功，设置session
            session.put("user", u);
            session.put("role", u.getRole());
            session.put("loginAttempts", 0);
            
            // 根据角色设置跳转目标
            if ("teacher".equals(u.getRole())) {
                redirectUrl = "/question/list.action";
            } else {
                redirectUrl = "/exam/list.action";
            }
            
            return SUCCESS;
            
        } catch (IllegalArgumentException e) {
            message = e.getMessage();
            // 增加登录失败计数
            Integer attempts = (Integer) session.get("loginAttempts");
            if (attempts == null) {
                attempts = 0;
            }
            attempts++;
            session.put("loginAttempts", attempts);
            
            // 超过5次失败，提示稍后重试
            if (attempts >= 5) {
                message = "登录失败次数过多，请稍后再试";
            }
            return ERROR;
        } catch (Exception e) {
            message = "登录失败：" + e.getMessage();
            return ERROR;
        }
    }

    public String logout() {
        Map<String, Object> session = ActionContext.getContext().getSession();
        session.clear();
        return SUCCESS;
    }

    public String changePassword() {
        Map<String, Object> session = ActionContext.getContext().getSession();
        User currentUser = (User) session.get("user");
        
        try {
            // CSRF验证
            String sessionToken = (String) session.get("csrfToken");
            if (!csrfToken.equals(sessionToken)) {
                message = "请求无效，请重试";
                return ERROR;
            }
            
            userService.changePassword(currentUser.getId(), oldPassword, newPassword);
            message = "密码修改成功";
            
            // 重新生成CSRF token
            session.put("csrfToken", UUID.randomUUID().toString());
            
        } catch (IllegalArgumentException e) {
            message = e.getMessage();
            return ERROR;
        } catch (Exception e) {
            message = e.getMessage();
            return ERROR;
        }
        return SUCCESS;
    }

    public String viewProfile() {
        Map<String, Object> session = ActionContext.getContext().getSession();
        user = (User) session.get("user");
        return SUCCESS;
    }

    // Getters and Setters
    public String getUsername() {
        return username;
    }

    public void setUsername(String username) {
        this.username = username;
    }

    public String getPassword() {
        return password;
    }

    public void setPassword(String password) {
        this.password = password;
    }

    public String getOldPassword() {
        return oldPassword;
    }

    public void setOldPassword(String oldPassword) {
        this.oldPassword = oldPassword;
    }

    public String getNewPassword() {
        return newPassword;
    }

    public void setNewPassword(String newPassword) {
        this.newPassword = newPassword;
    }

    public String getMessage() {
        return message;
    }

    public void setMessage(String message) {
        this.message = message;
    }

    public User getUser() {
        return user;
    }

    public void setUser(User user) {
        this.user = user;
    }

    public String getRedirectUrl() {
        return redirectUrl;
    }

    public String getCsrfToken() {
        return csrfToken;
    }

    public void setCsrfToken(String csrfToken) {
        this.csrfToken = csrfToken;
    }
}