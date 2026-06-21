<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="s" uri="/struts-tags" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>成绩统计</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: 'Microsoft YaHei', sans-serif; background: #f5f7fa; }
        .header { background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); color: white; padding: 20px 30px; }
        .header h1 { font-size: 22px; }
        .main-content { padding: 30px; max-width: 1000px; margin: 0 auto; }
        .stats-grid { display: grid; grid-template-columns: repeat(4, 1fr); gap: 20px; margin-bottom: 30px; }
        .stat-card { background: white; padding: 25px; border-radius: 12px; box-shadow: 0 2px 10px rgba(0,0,0,0.08); text-align: center; }
        .stat-card .value { font-size: 36px; font-weight: bold; color: #667eea; }
        .stat-card .label { color: #666; margin-top: 10px; }
        .chart-card { background: white; padding: 30px; border-radius: 12px; box-shadow: 0 2px 10px rgba(0,0,0,0.08); }
        .chart-card h3 { margin-bottom: 20px; color: #333; }
        .bar-chart { display: flex; align-items: flex-end; justify-content: space-between; height: 300px; border-bottom: 2px solid #eee; padding-bottom: 20px; }
        .bar { width: 15%; background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); border-radius: 5px 5px 0 0; position: relative; transition: height 0.5s; }
        .bar:hover { opacity: 0.8; }
        .bar span { position: absolute; bottom: -30px; left: 50%; transform: translateX(-50%); font-size: 12px; color: #666; }
        .bar .count { position: absolute; top: -30px; left: 50%; transform: translateX(-50%); font-size: 14px; font-weight: bold; color: #333; }
        .btn-back { background: #6c757d; color: white; padding: 12px 30px; border: none; border-radius: 5px; cursor: pointer; font-size: 16px; margin-top: 20px; }
    </style>
</head>
<body>
    <div class="header">
        <h1>成绩统计</h1>
    </div>
    
    <div class="main-content">
        <div class="stats-grid">
            <div class="stat-card">
                <div class="value"><s:property value="statistics.totalCount" /></div>
                <div class="label">参考人数</div>
            </div>
            <div class="stat-card">
                <div class="value"><s:property value="statistics.avgScore" /></div>
                <div class="label">平均分</div>
            </div>
            <div class="stat-card">
                <div class="value"><s:property value="statistics.maxScore" /></div>
                <div class="label">最高分</div>
            </div>
            <div class="stat-card">
                <div class="value"><s:property value="statistics.minScore" /></div>
                <div class="label">最低分</div>
            </div>
        </div>
        
        <div class="stats-grid">
            <div class="stat-card">
                <div class="value"><s:property value="statistics.passCount" /></div>
                <div class="label">及格人数</div>
            </div>
            <div class="stat-card">
                <div class="value"><s:property value="statistics.passRate" />%</div>
                <div class="label">及格率</div>
            </div>
            <div class="stat-card" style="grid-column: span 2;">
                <div class="value">成绩分布</div>
                <div class="label">各分数段人数统计</div>
            </div>
        </div>
        
        <div class="chart-card">
            <h3>分数段分布</h3>
            <div class="bar-chart">
                <div class="bar" style="height: <s:property value='distribution[0] * 3' />px;">
                    <span>0-59</span>
                    <div class="count"><s:property value="distribution[0]" /></div>
                </div>
                <div class="bar" style="height: <s:property value='distribution[1] * 3' />px;">
                    <span>60-69</span>
                    <div class="count"><s:property value="distribution[1]" /></div>
                </div>
                <div class="bar" style="height: <s:property value='distribution[2] * 3' />px;">
                    <span>70-79</span>
                    <div class="count"><s:property value="distribution[2]" /></div>
                </div>
                <div class="bar" style="height: <s:property value='distribution[3] * 3' />px;">
                    <span>80-89</span>
                    <div class="count"><s:property value="distribution[3]" /></div>
                </div>
                <div class="bar" style="height: <s:property value='distribution[4] * 3' />px;">
                    <span>90-100</span>
                    <div class="count"><s:property value="distribution[4]" /></div>
                </div>
            </div>
        </div>
        
        <button class="btn-back" onclick="window.location.href='<s:url action="teacherList" namespace="/score" />'">返回</button>
    </div>
</body>
</html>