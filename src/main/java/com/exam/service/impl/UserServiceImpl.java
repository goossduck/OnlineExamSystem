package com.exam.service.impl;

import com.exam.dao.UserDAO;
import com.exam.dao.impl.UserDAOImpl;
import com.exam.entity.User;
import com.exam.service.UserService;
import org.mindrot.jbcrypt.BCrypt;

public class UserServiceImpl implements UserService {
    private UserDAO userDAO = new UserDAOImpl();

    @Override
    public User login(String username, String password) {
        // 输入验证
        if (username == null || username.trim().isEmpty()) {
            throw new IllegalArgumentException("用户名不能为空");
        }
        if (password == null || password.isEmpty()) {
            throw new IllegalArgumentException("密码不能为空");
        }
        
        // 用户名格式验证
        if (username.length() < 3 || username.length() > 20) {
            throw new IllegalArgumentException("用户名长度应在3-20个字符之间");
        }
        if (!username.matches("^[a-zA-Z0-9_]+$")) {
            throw new IllegalArgumentException("用户名只能包含字母、数字和下划线");
        }
        
        User user = userDAO.findByUsername(username);
        if (user != null) {
            String storedPassword = user.getPassword();
            
            // 尝试BCrypt验证（新格式）
            try {
                if (BCrypt.checkpw(password, storedPassword)) {
                    return user;
                }
            } catch (Exception e) {
                // BCrypt验证失败，可能是旧格式密码
            }
            
            // 向后兼容：尝试明文比较（旧格式）
            if (password.equals(storedPassword)) {
                // 自动升级密码为BCrypt格式
                user.setPassword(BCrypt.hashpw(password, BCrypt.gensalt()));
                userDAO.update(user);
                return user;
            }
        }
        throw new IllegalArgumentException("用户名或密码错误");
    }

    @Override
    public void changePassword(Long userId, String oldPassword, String newPassword) {
        // 输入验证
        if (userId == null || userId <= 0) {
            throw new IllegalArgumentException("用户ID无效");
        }
        if (oldPassword == null || oldPassword.isEmpty()) {
            throw new IllegalArgumentException("原密码不能为空");
        }
        if (newPassword == null || newPassword.isEmpty()) {
            throw new IllegalArgumentException("新密码不能为空");
        }
        if (newPassword.length() < 6) {
            throw new IllegalArgumentException("密码长度至少为6个字符");
        }
        
        User user = userDAO.findById(userId);
        if (user == null) {
            throw new RuntimeException("用户不存在");
        }
        
        String storedPassword = user.getPassword();
        boolean passwordValid = false;
        
        // 尝试BCrypt验证
        try {
            if (BCrypt.checkpw(oldPassword, storedPassword)) {
                passwordValid = true;
            }
        } catch (Exception e) {
            // BCrypt验证失败，尝试明文比较
            if (oldPassword.equals(storedPassword)) {
                passwordValid = true;
            }
        }
        
        if (!passwordValid) {
            throw new RuntimeException("原密码不正确");
        }
        
        // 使用BCrypt加密新密码
        user.setPassword(BCrypt.hashpw(newPassword, BCrypt.gensalt()));
        userDAO.update(user);
    }

    @Override
    public User getUserById(Long id) {
        if (id == null || id <= 0) {
            throw new IllegalArgumentException("用户ID无效");
        }
        return userDAO.findById(id);
    }
    
    /**
     * 加密密码
     */
    public static String hashPassword(String password) {
        return BCrypt.hashpw(password, BCrypt.gensalt());
    }
}