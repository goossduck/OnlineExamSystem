package com.exam.interceptor;

import com.exam.entity.User;
import com.opensymphony.xwork2.ActionContext;
import com.opensymphony.xwork2.ActionInvocation;
import com.opensymphony.xwork2.interceptor.AbstractInterceptor;

import java.util.Map;

public class RoleInterceptor extends AbstractInterceptor {
    @Override
    public String intercept(ActionInvocation invocation) throws Exception {
        ActionContext context = invocation.getInvocationContext();
        Map<String, Object> session = context.getSession();
        User user = (User) session.get("user");
        
        if (user == null) {
            return "login";
        }
        
        String namespace = invocation.getProxy().getNamespace();
        
        if ("/teacher".equals(namespace) || "/question".equals(namespace) || "/paper".equals(namespace) || "/score".equals(namespace)) {
            if (!"teacher".equals(user.getRole())) {
                return "noPermission";
            }
        }
        
        return invocation.invoke();
    }
}