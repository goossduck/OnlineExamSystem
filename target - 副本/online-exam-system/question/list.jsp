<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="s" uri="/struts-tags" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>题库管理</title>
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
        .btn-add { background: #667eea; color: white; padding: 10px 25px; border-radius: 5px; text-decoration: none; display: inline-block; margin-bottom: 20px; }
        table { width: 100%; border-collapse: collapse; background: white; border-radius: 10px; overflow: hidden; box-shadow: 0 2px 10px rgba(0,0,0,0.08); }
        th, td { padding: 15px; text-align: left; border-bottom: 1px solid #eee; }
        th { background: #f8f9fa; font-weight: 600; color: #555; }
        tr:hover { background: #f8f9fa; }
        .action-links a { margin-right: 10px; padding: 5px 15px; border-radius: 3px; text-decoration: none; font-size: 14px; }
        .action-edit { background: #17a2b8; color: white; }
        .action-delete { background: #dc3545; color: white; }
        .pagination { margin-top: 20px; text-align: center; }
        .pagination a { padding: 8px 15px; border: 1px solid #ddd; border-radius: 5px; text-decoration: none; margin: 0 5px; }
        .pagination a.active { background: #667eea; color: white; border-color: #667eea; }
        .question-type { padding: 3px 8px; border-radius: 3px; font-size: 12px; }
        .type-single { background: #d4edda; color: #155724; }
        .type-multiple { background: #d1ecf1; color: #0c5460; }
        .type-judgment { background: #fff3cd; color: #856404; }
        .type-fill { background: #f8d7da; color: #721c24; }
    </style>
</head>
<body>
    <div class="header">
        <h1>题库管理</h1>
        <div class="nav-links">
            <a href="<s:url action='dashboard' namespace='/common' />">首页</a>
            <a href="<s:url action='list' namespace='/paper' />">试卷管理</a>
            <a href="<s:url action='list' namespace='/exam' />">考试管理</a>
        </div>
    </div>
    
    <div class="main-content">
        <a href="<s:url action='add' namespace='/question' />" class="btn-add">+ 添加试题</a>
        
        <div class="search-bar">
            <input type="text" name="keyword" placeholder="题干关键词" value="<s:property value='keyword' />">
            <select name="questionType">
                <option value="">全部题型</option>
                <option value="single_choice" <s:if test="questionType == 'single_choice'">selected</s:if>>单选题</option>
                <option value="multiple_choice" <s:if test="questionType == 'multiple_choice'">selected</s:if>>多选题</option>
                <option value="judgment" <s:if test="questionType == 'judgment'">selected</s:if>>判断题</option>
                <option value="fill_blank" <s:if test="questionType == 'fill_blank'">selected</s:if>>填空题</option>
            </select>
            <select name="difficulty">
                <option value="">全部难度</option>
                <option value="easy" <s:if test="difficulty == 'easy'">selected</s:if>>简单</option>
                <option value="medium" <s:if test="difficulty == 'medium'">selected</s:if>>中等</option>
                <option value="hard" <s:if test="difficulty == 'hard'">selected</s:if>>困难</option>
            </select>
            <input type="text" name="subject" placeholder="科目" value="<s:property value='subject' />">
            <button type="submit" form="searchForm">搜索</button>
        </div>
        <form id="searchForm" action="<s:url action='list' namespace='/question' />" method="get">
            <input type="hidden" name="keyword" value="<s:property value='keyword' />">
            <input type="hidden" name="questionType" value="<s:property value='questionType' />">
            <input type="hidden" name="difficulty" value="<s:property value='difficulty' />">
            <input type="hidden" name="subject" value="<s:property value='subject' />">
        </form>
        
        <table>
            <thead>
                <tr>
                    <th>ID</th>
                    <th>题型</th>
                    <th>题干</th>
                    <th>难度</th>
                    <th>分值</th>
                    <th>科目</th>
                    <th>操作</th>
                </tr>
            </thead>
            <tbody>
                <s:iterator value="questions">
                    <tr>
                        <td><s:property value="id" /></td>
                        <td>
                            <span class="question-type type-<s:property value='questionType' />">
                                <s:property value="questionTypeDesc" />
                            </span>
                        </td>
                        <td><s:property value="content.length() > 30 ? content.substring(0, 30) + '...' : content" /></td>
                        <td><s:property value="difficultyDesc" /></td>
                        <td><s:property value="score" />分</td>
                        <td><s:property value="subject" /></td>
                        <td class="action-links">
                            <a href="<s:url action='edit' namespace='/question' />?id=<s:property value='id' />" class="action-edit">编辑</a>
                            <a href="<s:url action='delete' namespace='/question' />?id=<s:property value='id' />" class="action-delete" onclick="return confirm('确定要删除吗？')">删除</a>
                        </td>
                    </tr>
                </s:iterator>
            </tbody>
        </table>
        
        <div class="pagination">
            <c:if test="page > 1">
                <a href="<s:url action='list' namespace='/question' />?page=${page-1}&keyword=${keyword}&questionType=${questionType}&difficulty=${difficulty}&subject=${subject}">上一页</a>
            </c:if>
            <c:forEach var="i" begin="1" end="${(totalCount + pageSize - 1) / pageSize}">
                <a href="<s:url action='list' namespace='/question' />?page=${i}&keyword=${keyword}&questionType=${questionType}&difficulty=${difficulty}&subject=${subject}" <c:if test="i == page">class="active"</c:if>>${i}</a>
            </c:forEach>
            <c:if test="page < (totalCount + pageSize - 1) / pageSize">
                <a href="<s:url action='list' namespace='/question' />?page=${page+1}&keyword=${keyword}&questionType=${questionType}&difficulty=${difficulty}&subject=${subject}">下一页</a>
            </c:if>
        </div>
    </div>
</body>
</html>