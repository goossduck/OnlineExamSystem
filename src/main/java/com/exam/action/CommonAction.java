package com.exam.action;

import com.exam.entity.User;
import com.opensymphony.xwork2.ActionContext;
import com.opensymphony.xwork2.ActionSupport;

import java.util.Map;

public class CommonAction extends ActionSupport {

    private User currentUser;

    public String dashboard() {
        Map<String, Object> session = ActionContext.getContext().getSession();
        currentUser = (User) session.get("user");
        return SUCCESS;
    }

    public User getCurrentUser() {
        return currentUser;
    }

    public void setCurrentUser(User currentUser) {
        this.currentUser = currentUser;
    }
}