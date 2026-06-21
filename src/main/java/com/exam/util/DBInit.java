package com.exam.util;

import com.exam.entity.User;
import com.exam.dao.UserDAO;
import com.exam.dao.impl.UserDAOImpl;
import org.mindrot.jbcrypt.BCrypt;

public class DBInit {
    public static void init() {
        UserDAO userDAO = new UserDAOImpl();
        
        try {
            // 检查是否已有用户
            User teacher = userDAO.findByUsername("teacher");
            if (teacher == null) {
                // 创建教师用户
                User t = new User();
                t.setUsername("teacher");
                t.setPassword(BCrypt.hashpw("123456", BCrypt.gensalt()));
                t.setName("张老师");
                t.setRole("teacher");
                userDAO.save(t);
                System.out.println("Created teacher user: teacher/123456");
            }
            
            User student = userDAO.findByUsername("student");
            if (student == null) {
                // 创建学生用户
                User s = new User();
                s.setUsername("student");
                s.setPassword(BCrypt.hashpw("123456", BCrypt.gensalt()));
                s.setName("李四");
                s.setRole("student");
                userDAO.save(s);
                System.out.println("Created student user: student/123456");
            }
            
            System.out.println("Database initialization completed!");
        } catch (Exception e) {
            System.err.println("Database initialization failed: " + e.getMessage());
            e.printStackTrace();
        }
    }
}