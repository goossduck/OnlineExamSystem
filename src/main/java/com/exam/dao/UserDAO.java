package com.exam.dao;

import com.exam.entity.User;

public interface UserDAO {
    User findByUsername(String username);
    User findById(Long id);
    void save(User user);
    void update(User user);
}