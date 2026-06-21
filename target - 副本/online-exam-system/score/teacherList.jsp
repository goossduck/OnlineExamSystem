<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="s" uri="/struts-tags" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>学生成绩管理</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: 'Microsoft YaHei', sans-serif; background: #f5f7fa; }
        .header { background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); color: white; padding: 20px 30px; display: flex; justify-content: space-between; align-items: center; }
        .header h1 { font-size: 22px; }
        .nav-links a { color: white; margin-left: 20px; text-decoration: none; }
        .main-content { padding: 30px; }
        .search-bar { background: white; padding: 20px; border-radius: 10px; box-shadow: 0 2px 10px rgba(0,0,0,0.08); margin-bottom: 20px; }
        .search-bar input, .search-bar select { padding: 8px 12px; margin-right: 10px; border: 1px solid #ddd; border-radius: 5px; }
        .search-bar button { padding: 8px 20px; background: #667eea; color: white; border: none; border-radius: 5px; cursor: pointer; }
        table { width: 100%; border-collapse: collapse; background: white; border-radius: 10px; overflow: hidden; box-shadow: 0 2px 10px rgba(0,0,0,0.08); }
        th, td { padding: 15px; text-align: left; border-bottom: 1px solid #eee; }
        th { background: #f8f9fa; font-weight: 600; color: #555; }
        tr:hover { background: #f8f9fa; }
        .action-links a { margin-right: 10px; padding: 5px 15px; border-radius: 3px; text-decoration: none; font-size: 14px; }
        .action-detail { background: #17a2b8; color: white; }
        .action-statistics { background: #667eea; color: white; }
    </style>
</head>
<body>
    <div class="header">
        <h1>学生成绩管理</h1>
        <div class="nav-links">
            <a href="<s:url action='dashboard' namespace='/common' />">首页</a>
            <a href="<s:url action='list' namespace='/exam' />">考试管理</a>
        </div>
    </div>
    
    <div class="main-content">
        <div class="search-bar">
            <select name="examId">
                <option value="">选择考试</option>
                <s:iterator value="exams">
                    <option value="<s:property value='id' />"><s:property value='title' /></option>
                </s:iterator>
            </select>
            <button onclick="showStatistics()">查看统计</button>
        </div>
        
        <table>
            <thead>
                <tr>
                    <th>学生姓名</th>
                    <th>学号</th>
                    <th>班级</th>
                    <th>考试名称</th>
                    <th>总分</th>
                    <th>正确率</th>
                    <th>提交时间</th>
                    <th>操作</th>
                </tr>
            </thead>
            <tbody>
                <s:iterator value="scores">
                    <tr>
                        <td><s:property value="student.name" /></td>
                        <td><s:property value="student.studentNo" /></td>
                        <td><s:property value="student.className" /></td>
                        <td><s:property value="exam.title" /></td>
                        <td><s:property value="totalScore" /></td>
                        <td><s:property value="accuracy" />%</td>
                        <td><s:property value="submitTime" /></td>
                        <td class="action-links">
                            <a href="<s:url action='detail' namespace='/score' />?id=<s:property value='id' />" class="action-detail">详情</a>
                        </td>
                    </tr>
                </s:iterator>
            </tbody>
        </table>
        
        <s:if test="scores == null || scores.isEmpty()">
            <div style="text-align: center; padding: 50px; background: white; border-radius: 10px; margin-top: 20px;">
                <p style="color: #999; font-size: 16px;">暂无成绩数据</p>
            </div>
        </s:if>
    </div>
    
    <script>
        function showStatistics() {
            var examId = document.querySelector('select[name="examId"]').value;
            if (examId) {
                window.location.href = '<s:url action="statistics" namespace="/score" />?examId=' + examId;
            }
        }
    </script>
</body>
</html>