package com.exam.test;

import com.exam.entity.User;
import com.exam.service.UserService;
import com.exam.service.impl.UserServiceImpl;
import org.junit.Before;
import org.junit.Test;

import static org.junit.Assert.*;

public class UserServiceTest {
    
    private UserService userService;
    
    @Before
    public void setUp() {
        userService = new UserServiceImpl();
    }
    
    @Test
    public void testLoginWithValidCredentials() {
        // 测试使用正确的用户名和密码登录
        try {
            User user = userService.login("teacher", "123456");
            assertNotNull("登录成功应返回用户对象", user);
            assertEquals("用户名应匹配", "teacher", user.getUsername());
            assertEquals("角色应正确", "teacher", user.getRole());
        } catch (Exception e) {
            fail("有效凭证登录不应抛出异常: " + e.getMessage());
        }
    }
    
    @Test
    public void testLoginWithInvalidPassword() {
        // 测试使用错误密码登录
        try {
            userService.login("teacher", "wrongpassword");
            fail("使用错误密码登录应抛出异常");
        } catch (IllegalArgumentException e) {
            assertEquals("错误信息应正确", "用户名或密码错误", e.getMessage());
        }
    }
    
    @Test
    public void testLoginWithNonExistentUser() {
        // 测试使用不存在的用户登录
        try {
            userService.login("nonexistent", "123456");
            fail("使用不存在的用户登录应抛出异常");
        } catch (IllegalArgumentException e) {
            assertEquals("错误信息应正确", "用户名或密码错误", e.getMessage());
        }
    }
    
    @Test
    public void testLoginWithEmptyUsername() {
        // 测试使用空用户名登录
        try {
            userService.login("", "123456");
            fail("使用空用户名登录应抛出异常");
        } catch (IllegalArgumentException e) {
            assertEquals("错误信息应正确", "用户名不能为空", e.getMessage());
        }
    }
    
    @Test
    public void testLoginWithEmptyPassword() {
        // 测试使用空密码登录
        try {
            userService.login("teacher", "");
            fail("使用空密码登录应抛出异常");
        } catch (IllegalArgumentException e) {
            assertEquals("错误信息应正确", "密码不能为空", e.getMessage());
        }
    }
    
    @Test
    public void testLoginWithNullUsername() {
        // 测试使用null用户名登录
        try {
            userService.login(null, "123456");
            fail("使用null用户名登录应抛出异常");
        } catch (IllegalArgumentException e) {
            assertEquals("错误信息应正确", "用户名不能为空", e.getMessage());
        }
    }
    
    @Test
    public void testLoginWithNullPassword() {
        // 测试使用null密码登录
        try {
            userService.login("teacher", null);
            fail("使用null密码登录应抛出异常");
        } catch (IllegalArgumentException e) {
            assertEquals("错误信息应正确", "密码不能为空", e.getMessage());
        }
    }
    
    @Test
    public void testLoginWithShortUsername() {
        // 测试使用过短的用户名登录
        try {
            userService.login("ab", "123456");
            fail("使用过短用户名登录应抛出异常");
        } catch (IllegalArgumentException e) {
            assertEquals("错误信息应正确", "用户名长度应在3-20个字符之间", e.getMessage());
        }
    }
    
    @Test
    public void testLoginWithInvalidUsernameCharacters() {
        // 测试使用包含非法字符的用户名登录
        try {
            userService.login("teacher@test", "123456");
            fail("使用非法字符用户名登录应抛出异常");
        } catch (IllegalArgumentException e) {
            assertEquals("错误信息应正确", "用户名只能包含字母、数字和下划线", e.getMessage());
        }
    }
    
    @Test
    public void testPasswordHashing() {
        // 测试密码加密功能
        String password = "123456";
        String hashed = UserServiceImpl.hashPassword(password);
        
        assertNotNull("加密后的密码不应为null", hashed);
        assertNotEquals("加密后的密码应与原密码不同", password, hashed);
        
        // 验证BCrypt验证功能
        assertTrue("BCrypt应能验证正确的密码", 
            org.mindrot.jbcrypt.BCrypt.checkpw(password, hashed));
        assertFalse("BCrypt应拒绝错误的密码", 
            org.mindrot.jbcrypt.BCrypt.checkpw("wrong", hashed));
    }
    
    @Test
    public void testGetUserById() {
        // 测试通过ID获取用户
        try {
            User user = userService.login("teacher", "123456");
            User found = userService.getUserById(user.getId());
            assertNotNull("应能找到用户", found);
            assertEquals("用户ID应匹配", user.getId(), found.getId());
        } catch (Exception e) {
            fail("获取用户信息不应抛出异常: " + e.getMessage());
        }
    }
    
    @Test
    public void testGetUserByIdWithInvalidId() {
        // 测试使用无效ID获取用户
        try {
            userService.getUserById(null);
            fail("使用null ID应抛出异常");
        } catch (IllegalArgumentException e) {
            assertEquals("错误信息应正确", "用户ID无效", e.getMessage());
        }
        
        try {
            userService.getUserById(-1L);
            fail("使用负数ID应抛出异常");
        } catch (IllegalArgumentException e) {
            assertEquals("错误信息应正确", "用户ID无效", e.getMessage());
        }
    }
}