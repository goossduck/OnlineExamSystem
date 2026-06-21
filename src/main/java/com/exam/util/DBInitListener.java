package com.exam.util;

import javax.servlet.ServletContextEvent;
import javax.servlet.ServletContextListener;

public class DBInitListener implements ServletContextListener {
    @Override
    public void contextInitialized(ServletContextEvent sce) {
        DBInit.init();
    }

    @Override
    public void contextDestroyed(ServletContextEvent sce) {
        // Nothing to do
    }
}