package com.exam.service;

import com.exam.entity.User;

public interface UserService {
    User login(String username, String password);
    void changePassword(Long userId, String oldPassword, String newPassword);
    User getUserById(Long id);
}