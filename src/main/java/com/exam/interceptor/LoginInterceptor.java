package com.exam.interceptor;

import com.exam.entity.User;
import com.exam.util.DBInit;
import com.opensymphony.xwork2.ActionContext;
import com.opensymphony.xwork2.ActionInvocation;
import com.opensymphony.xwork2.interceptor.AbstractInterceptor;

import java.util.Map;

public class LoginInterceptor extends AbstractInterceptor {
    private static boolean initialized = false;
    
    @Override
    public String intercept(ActionInvocation invocation) throws Exception {
        // 初始化数据库（只执行一次）
        if (!initialized) {
            DBInit.init();
            initialized = true;
        }
        
        ActionContext context = invocation.getInvocationContext();
        Map<String, Object> session = context.getSession();
        User user = (User) session.get("user");
        
        String actionName = invocation.getProxy().getActionName();
        
        if ("login".equals(actionName) || "logout".equals(actionName)) {
            return invocation.invoke();
        }
        
        if (user == null) {
            return "login";
        }
        
        return invocation.invoke();
    }
}