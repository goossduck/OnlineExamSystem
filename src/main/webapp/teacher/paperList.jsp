<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="s" uri="/struts-tags" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>试卷管理 - 在线考试系统</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body {
            font-family: 'Microsoft YaHei', 'PingFang SC', sans-serif;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
            padding: 20px;
        }
        .container {
            max-width: 1400px;
            margin: 0 auto;
            background: white;
            border-radius: 16px;
            box-shadow: 0 25px 80px rgba(0,0,0,0.15);
            padding: 30px;
        }
        
        /* 导航栏 */
        .nav-bar {
            background: #2c3e50;
            padding: 15px 20px;
            border-radius: 12px;
            margin-bottom: 30px;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        .nav-bar .brand { color: white; font-size: 18px; font-weight: 700; }
        .nav-bar .nav-links { display: flex; gap: 20px; }
        .nav-bar .nav-links a {
            color: rgba(255,255,255,0.8);
            text-decoration: none;
            padding: 8px 16px;
            border-radius: 6px;
            transition: all 0.3s ease;
        }
        .nav-bar .nav-links a:hover { background: rgba(255,255,255,0.1); color: white; }
        .nav-bar .nav-links a.active { background: #667eea; color: white; }
        
        /* 标题区域 */
        .header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 30px;
        }
        .header h1 { color: #2c3e50; font-size: 28px; font-weight: 700; }
        .header-actions { display: flex; gap: 12px; }
        
        /* 按钮样式 */
        .btn {
            padding: 12px 24px;
            border: none;
            border-radius: 10px;
            font-size: 14px;
            font-weight: 600;
            cursor: pointer;
            text-decoration: none;
            transition: all 0.3s ease;
            display: inline-flex;
            align-items: center;
            gap: 8px;
        }
        .btn-primary {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
        }
        .btn-primary:hover { transform: translateY(-2px); box-shadow: 0 8px 20px rgba(102,126,234,0.4); }
        .btn-secondary {
            background: linear-gradient(135deg, #00b09b 0%, #96c93d 100%);
            color: white;
        }
        .btn-secondary:hover { transform: translateY(-2px); box-shadow: 0 8px 20px rgba(0,176,155,0.4); }
        .btn-info {
            background: #3498db;
            color: white;
        }
        .btn-info:hover { background: #2980b9; }
        .btn-sm { padding: 8px 16px; font-size: 13px; }
        
        /* 表格样式 */
        .table-container {
            background: white;
            border-radius: 12px;
            overflow: hidden;
            box-shadow: 0 4px 20px rgba(0,0,0,0.08);
        }
        table {
            width: 100%;
            border-collapse: collapse;
        }
        thead {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
        }
        th {
            padding: 16px 12px;
            text-align: left;
            font-weight: 600;
            font-size: 14px;
        }
        td {
            padding: 14px 12px;
            border-bottom: 1px solid #f0f0f0;
            color: #2c3e50;
            font-size: 14px;
        }
        tbody tr:hover {
            background: #f8fafc;
        }
        tbody tr:last-child td {
            border-bottom: none;
        }
        
        /* 空状态 */
        .empty-state {
            text-align: center;
            padding: 60px 20px;
            color: #95a5a6;
        }
        .empty-state .icon { font-size: 64px; margin-bottom: 20px; }
        .empty-state h3 { color: #7f8c8d; margin-bottom: 10px; }
        .empty-state p { font-size: 14px; margin-bottom: 20px; }
        
        /* 状态标签 */
        .status-badge {
            padding: 4px 12px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: 600;
        }
        .status-badge.active { background: #d4edda; color: #155724; }
        .status-badge.inactive { background: #f8d7da; color: #721c24; }
        
        /* 统计卡片 */
        .stats-cards {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 20px;
            margin-bottom: 30px;
        }
        .stat-card {
            background: linear-gradient(135deg, rgba(102,126,234,0.1), rgba(118,75,162,0.1));
            border: 2px solid rgba(102,126,234,0.2);
            padding: 20px;
            border-radius: 12px;
            text-align: center;
        }
        .stat-card .icon { font-size: 32px; margin-bottom: 10px; }
        .stat-card .value { font-size: 28px; font-weight: 700; color: #2c3e50; }
        .stat-card .label { font-size: 13px; color: #7f8c8d; margin-top: 5px; }
        
        /* 操作按钮组 */
        .action-group {
            display: flex;
            gap: 8px;
        }
    </style>
</head>
<body>
    <div class="container">
        <!-- 导航栏 -->
        <div class="nav-bar">
            <div class="brand">📚 在线考试系统 - 教师端</div>
            <div class="nav-links">
                <a href="<s:url action='list' namespace='/question'/>">题库管理</a>
                <a href="<s:url action='list' namespace='/paper'/>" class="active">试卷管理</a>
                <a href="<s:url action='teacherList' namespace='/score'/>">成绩管理</a>
                <a href="<s:url action='logout' namespace='/user'/>">退出登录</a>
            </div>
        </div>
        
        <!-- 标题区域 -->
        <div class="header">
            <h1>📝 试卷管理</h1>
            <div class="header-actions">
                <a href="<s:url action='manual' namespace='/paper'/>" class="btn btn-secondary">
                    ✋ 手动组卷
                </a>
                <a href="<s:url action='random' namespace='/paper'/>" class="btn btn-primary">
                    🎲 随机组卷
                </a>
            </div>
        </div>
        
        <!-- 统计卡片 -->
        <div class="stats-cards">
            <div class="stat-card">
                <div class="icon">📋</div>
                <div class="value"><s:property value="papers.size()" /></div>
                <div class="label">试卷总数</div>
            </div>
            <div class="stat-card">
                <div class="icon">✅</div>
                <div class="value"><s:property value="papers.size()" /></div>
                <div class="label">已发布</div>
            </div>
            <div class="stat-card">
                <div class="icon">⏰</div>
                <div class="value">-</div>
                <div class="label">进行中</div>
            </div>
            <div class="stat-card">
                <div class="icon">📊</div>
                <div class="value">-</div>
                <div class="label">已完成</div>
            </div>
        </div>
        
        <!-- 试卷列表 -->
        <div class="table-container">
            <table>
                <thead>
                    <tr>
                        <th>序号</th>
                        <th>试卷名称</th>
                        <th>考试时长</th>
                        <th>总分</th>
                        <th>开始时间</th>
                        <th>结束时间</th>
                        <th>创建时间</th>
                        <th>操作</th>
                    </tr>
                </thead>
                <tbody>
                    <s:if test="papers == null || papers.isEmpty()">
                        <tr>
                            <td colspan="8">
                                <div class="empty-state">
                                    <div class="icon">📭</div>
                                    <h3>暂无试卷</h3>
                                    <p>点击上方按钮创建新试卷</p>
                                    <a href="<s:url action='random' namespace='/paper'/>" class="btn btn-primary">🎲 立即随机组卷</a>
                                    <a href="<s:url action='manual' namespace='/paper'/>" class="btn btn-secondary" style="margin-left: 10px;">✋ 手动组卷</a>
                                </div>
                            </td>
                        </tr>
                    </s:if>
                    <s:iterator value="papers" status="st">
                        <tr>
                            <td><s:property value="#st.index + 1" /></td>
                            <td><strong><s:property value="paperName" /></strong></td>
                            <td><s:property value="duration" />分钟</td>
                            <td><s:property value="totalScore" />分</td>
                            <td>
                                <s:if test="startTime != null">
                                    <s:date name="startTime" format="yyyy-MM-dd HH:mm" />
                                </s:if>
                                <s:else>-</s:else>
                            </td>
                            <td>
                                <s:if test="endTime != null">
                                    <s:date name="endTime" format="yyyy-MM-dd HH:mm" />
                                </s:if>
                                <s:else>-</s:else>
                            </td>
                            <td>
                                <s:if test="createTime != null">
                                    <s:date name="createTime" format="yyyy-MM-dd HH:mm" />
                                </s:if>
                                <s:else>-</s:else>
                            </td>
                            <td>
                                <div class="action-group">
                                    <a href="<s:url action='statistics' namespace='/score'/>?paperId=<s:property value='id'/>" class="btn btn-info btn-sm">📊 成绩</a>
                                </div>
                            </td>
                        </tr>
                    </s:iterator>
                </tbody>
            </table>
        </div>
    </div>
</body>
</html>
