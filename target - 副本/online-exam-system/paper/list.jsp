<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="s" uri="/struts-tags" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>试卷管理</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: 'Microsoft YaHei', sans-serif; background: #f5f7fa; }
        .header { background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); color: white; padding: 20px 30px; display: flex; justify-content: space-between; align-items: center; }
        .header h1 { font-size: 22px; }
        .nav-links a { color: white; margin-left: 20px; text-decoration: none; }
        .main-content { padding: 30px; }
        .btn-add { background: #667eea; color: white; padding: 10px 25px; border-radius: 5px; text-decoration: none; display: inline-block; margin-bottom: 20px; margin-right: 10px; }
        table { width: 100%; border-collapse: collapse; background: white; border-radius: 10px; overflow: hidden; box-shadow: 0 2px 10px rgba(0,0,0,0.08); }
        th, td { padding: 15px; text-align: left; border-bottom: 1px solid #eee; }
        th { background: #f8f9fa; font-weight: 600; color: #555; }
        tr:hover { background: #f8f9fa; }
        .action-links a { margin-right: 10px; padding: 5px 15px; border-radius: 3px; text-decoration: none; font-size: 14px; }
        .action-view { background: #17a2b8; color: white; }
        .action-edit { background: #ffc107; color: #333; }
        .action-publish { background: #28a745; color: white; }
        .status-draft { color: #dc3545; }
        .status-published { color: #28a745; }
    </style>
</head>
<body>
    <div class="header">
        <h1>试卷管理</h1>
        <div class="nav-links">
            <a href="<s:url action='dashboard' namespace='/common' />">首页</a>
            <a href="<s:url action='list' namespace='/question' />">题库管理</a>
            <a href="<s:url action='list' namespace='/exam' />">考试管理</a>
        </div>
    </div>
    
    <div class="main-content">
        <a href="<s:url action='create' namespace='/paper' />" class="btn-add">+ 手动组卷</a>
        <a href="<s:url action='randomCreate' namespace='/paper' />" class="btn-add">+ 随机组卷</a>
        
        <table>
            <thead>
                <tr>
                    <th>ID</th>
                    <th>试卷名称</th>
                    <th>科目</th>
                    <th>题目数</th>
                    <th>总分</th>
                    <th>状态</th>
                    <th>操作</th>
                </tr>
            </thead>
            <tbody>
                <s:iterator value="papers">
                    <tr>
                        <td><s:property value="id" /></td>
                        <td><s:property value="title" /></td>
                        <td><s:property value="subject" /></td>
                        <td><s:property value="questionCount" /></td>
                        <td><s:property value="totalScore" />分</td>
                        <td>
                            <span class="status-<s:property value='status' />">
                                <s:if test="status == 'draft'">草稿</s:if>
                                <s:if test="status == 'published'">已发布</s:if>
                            </span>
                        </td>
                        <td class="action-links">
                            <a href="<s:url action='view' namespace='/paper' />?id=<s:property value='id' />" class="action-view">预览</a>
                            <a href="<s:url action='create' namespace='/paper' />?id=<s:property value='id' />" class="action-edit">编辑</a>
                            <s:if test="status == 'draft'">
                                <a href="<s:url action='publish' namespace='/paper' />?id=<s:property value='id' />" class="action-publish">发布</a>
                            </s:if>
                        </td>
                    </tr>
                </s:iterator>
            </tbody>
        </table>
        
        <s:if test="papers == null || papers.isEmpty()">
            <div style="text-align: center; padding: 50px; background: white; border-radius: 10px; margin-top: 20px;">
                <p style="color: #999; font-size: 16px;">暂无试卷</p>
            </div>
        </s:if>
    </div>
</body>
</html>