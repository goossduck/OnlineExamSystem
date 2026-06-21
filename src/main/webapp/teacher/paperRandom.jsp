<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="s" uri="/struts-tags" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>随机组卷 - 在线考试系统</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body {
            font-family: 'Microsoft YaHei', 'PingFang SC', sans-serif;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
            padding: 20px;
        }
        .container {
            max-width: 900px;
            margin: 0 auto;
            background: white;
            border-radius: 16px;
            box-shadow: 0 25px 80px rgba(0,0,0,0.15);
            padding: 40px;
        }
        .header {
            text-align: center;
            margin-bottom: 40px;
        }
        .header h1 { color: #2c3e50; font-size: 32px; font-weight: 700; margin-bottom: 8px; }
        .header p { color: #7f8c8d; font-size: 14px; }
        
        /* 预设方案卡片 */
        .preset-section { margin-bottom: 40px; }
        .preset-section h3 { color: #34495e; font-size: 18px; margin-bottom: 16px; }
        .preset-cards { display: grid; grid-template-columns: repeat(auto-fit, minmax(180px, 1fr)); gap: 16px; }
        .preset-card {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 20px;
            border-radius: 12px;
            cursor: pointer;
            transition: all 0.3s ease;
            text-align: center;
        }
        .preset-card:hover { transform: translateY(-4px); box-shadow: 0 12px 30px rgba(102,126,234,0.4); }
        .preset-card.selected { border: 3px solid #2c3e50; background: #2c3e50; }
        .preset-card .title { font-size: 20px; font-weight: 700; margin-bottom: 8px; }
        .preset-card .desc { font-size: 12px; opacity: 0.9; }
        
        /* 提示信息 */
        .info-box {
            background: #f8fafc;
            border-left: 4px solid #667eea;
            padding: 16px 20px;
            border-radius: 8px;
            margin-bottom: 30px;
            color: #64748b;
            font-size: 14px;
        }
        .info-box strong { color: #667eea; }
        
        /* 表单样式 */
        .form-section {
            background: #fafbfc;
            padding: 30px;
            border-radius: 12px;
            margin-bottom: 30px;
        }
        .form-section h3 { color: #34495e; font-size: 18px; margin-bottom: 20px; padding-bottom: 10px; border-bottom: 2px solid #e8ecf0; }
        
        .form-group { margin-bottom: 20px; }
        .form-group label {
            display: block;
            margin-bottom: 8px;
            color: #34495e;
            font-weight: 600;
            font-size: 14px;
        }
        .form-group label .required { color: #e74c3c; margin-left: 4px; }
        .form-group input[type="text"],
        .form-group input[type="number"],
        .form-group input[type="datetime-local"],
        .form-group select {
            width: 100%;
            padding: 12px 16px;
            border: 2px solid #e8ecf0;
            border-radius: 8px;
            font-size: 14px;
            color: #2c3e50;
            background: white;
            transition: all 0.3s ease;
        }
        .form-group input:focus, .form-group select:focus {
            outline: none;
            border-color: #667eea;
            box-shadow: 0 0 0 3px rgba(102,126,234,0.1);
        }
        
        /* 题目数量网格 */
        .question-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 16px;
        }
        .question-item {
            background: white;
            padding: 20px;
            border-radius: 10px;
            border: 2px solid #e8ecf0;
        }
        .question-item .icon { font-size: 28px; margin-bottom: 10px; }
        .question-item .label { font-size: 14px; color: #7f8c8d; margin-bottom: 8px; }
        .question-item input {
            width: 100%;
            padding: 10px;
            border: 2px solid #e8ecf0;
            border-radius: 6px;
            font-size: 16px;
            text-align: center;
        }
        .question-item input:focus {
            outline: none;
            border-color: #667eea;
        }
        .question-item.total { border-color: #667eea; background: linear-gradient(135deg, rgba(102,126,234,0.1), rgba(118,75,162,0.1)); }
        .question-item .total-label { font-size: 12px; color: #667eea; margin-top: 8px; font-weight: 600; }
        
        /* 时间计算提示 */
        .time-hint {
            background: linear-gradient(135deg, #00b09b 0%, #96c93d 100%);
            color: white;
            padding: 10px 16px;
            border-radius: 6px;
            font-size: 13px;
            margin-top: 8px;
            display: none;
        }
        .time-hint.show { display: block; }
        
        /* 难度分布 */
        .difficulty-section { margin-top: 20px; }
        .difficulty-grid { display: grid; grid-template-columns: repeat(3, 1fr); gap: 12px; }
        .difficulty-item {
            display: flex;
            align-items: center;
            gap: 10px;
            padding: 12px 16px;
            background: white;
            border-radius: 8px;
            border: 2px solid #e8ecf0;
        }
        .difficulty-item.easy { border-color: #27ae60; }
        .difficulty-item.medium { border-color: #f39c12; }
        .difficulty-item.hard { border-color: #e74c3c; }
        .difficulty-item .badge {
            padding: 4px 10px;
            border-radius: 20px;
            font-size: 11px;
            font-weight: 600;
        }
        .difficulty-item.easy .badge { background: #27ae60; color: white; }
        .difficulty-item.medium .badge { background: #f39c12; color: white; }
        .difficulty-item.hard .badge { background: #e74c3c; color: white; }
        .difficulty-item input {
            flex: 1;
            padding: 6px 10px;
            border: 1px solid #e8ecf0;
            border-radius: 4px;
            font-size: 14px;
        }
        
        /* 按钮样式 */
        .btn-group { display: flex; gap: 16px; justify-content: center; margin-top: 40px; }
        .btn {
            padding: 14px 40px;
            border: none;
            border-radius: 10px;
            font-size: 16px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
        }
        .btn-primary {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
        }
        .btn-primary:hover { transform: translateY(-2px); box-shadow: 0 12px 30px rgba(102,126,234,0.4); }
        .btn-primary:disabled { opacity: 0.6; cursor: not-allowed; transform: none; }
        .btn-secondary {
            background: #e8ecf0;
            color: #7f8c8d;
        }
        .btn-secondary:hover { background: #dde1e6; }
        
        /* 错误提示 */
        .error-message {
            background: #fff5f5;
            color: #c53030;
            padding: 12px 16px;
            border-radius: 8px;
            margin-bottom: 20px;
            font-size: 14px;
            border-left: 4px solid #fc8181;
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
        
        /* 统计摘要 */
        .summary {
            background: linear-gradient(135deg, rgba(102,126,234,0.1), rgba(118,75,162,0.1));
            border: 2px solid rgba(102,126,234,0.3);
            padding: 20px;
            border-radius: 12px;
            margin-bottom: 30px;
        }
        .summary h4 { color: #667eea; font-size: 14px; margin-bottom: 12px; }
        .summary-items { display: grid; grid-template-columns: repeat(auto-fit, minmax(120px, 1fr)); gap: 16px; }
        .summary-item { text-align: center; }
        .summary-item .value { font-size: 28px; font-weight: 700; color: #2c3e50; }
        .summary-item .label { font-size: 12px; color: #7f8c8d; margin-top: 4px; }
        
        /* 知识点选择 */
        .knowledge-section { margin-top: 20px; }
        .knowledge-tags { display: flex; flex-wrap: wrap; gap: 8px; margin-top: 10px; }
        .knowledge-tag {
            padding: 6px 14px;
            background: #e8ecf0;
            color: #5a6672;
            border-radius: 20px;
            font-size: 13px;
            cursor: pointer;
            transition: all 0.2s ease;
        }
        .knowledge-tag:hover { background: #dde1e6; }
        .knowledge-tag.selected { background: #667eea; color: white; }
    </style>
</head>
<body>
    <div class="container">
        <!-- 导航栏 -->
        <div class="nav-bar">
            <div class="brand">📚 在线考试系统 - 教师端</div>
            <div class="nav-links">
                <a href="<s:url action='list' namespace='/question'/>">题库管理</a>
                <a href="<s:url action='list' namespace='/paper'/>">试卷管理</a>
                <a href="<s:url action='teacherList' namespace='/score'/>">成绩管理</a>
                <a href="<s:url action='logout' namespace='/user'/>">退出登录</a>
            </div>
        </div>
        
        <!-- 标题 -->
        <div class="header">
            <h1>🎲 随机组卷</h1>
            <p>智能随机生成试卷，系统自动从题库中抽取题目</p>
        </div>
        
        <!-- 错误提示 -->
        <s:if test="message != null && message != ''">
            <div class="error-message"><s:property value="message" /></div>
        </s:if>
        
        <!-- 预设方案 -->
        <div class="preset-section">
            <h3>📋 快速选择预设方案</h3>
            <div class="preset-cards">
                <div class="preset-card" onclick="applyPreset('small')">
                    <div class="title">小测</div>
                    <div class="desc">20题 / 30分钟</div>
                </div>
                <div class="preset-card" onclick="applyPreset('medium')">
                    <div class="title">单元测试</div>
                    <div class="desc">50题 / 90分钟</div>
                </div>
                <div class="preset-card" onclick="applyPreset('large')">
                    <div class="title">期中/期末</div>
                    <div class="desc">100题 / 120分钟</div>
                </div>
                <div class="preset-card" onclick="applyPreset('custom')">
                    <div class="title">自定义</div>
                    <div class="desc">灵活配置</div>
                </div>
            </div>
        </div>
        
        <!-- 表单 -->
        <s:form action="generateRandom" namespace="/paper" method="post" theme="simple" id="paperForm">
            <!-- 试卷基本信息 -->
            <div class="form-section">
                <h3>📝 试卷基本信息</h3>
                <div class="form-group">
                    <label>试卷名称 <span class="required">*</span></label>
                    <input type="text" name="paperName" id="paperName" placeholder="例如：2024年春季学期Java程序设计期末考试" required />
                </div>
            </div>
            
            <!-- 题目配置 -->
            <div class="form-section">
                <h3>📚 题目数量配置</h3>
                <div class="question-grid">
                    <div class="question-item">
                        <div class="icon">☑️</div>
                        <div class="label">单选题</div>
                        <input type="number" name="singleCount" id="singleCount" value="0" min="0" onchange="updateTotal()" />
                    </div>
                    <div class="question-item">
                        <div class="icon">☑️☑️</div>
                        <div class="label">多选题</div>
                        <input type="number" name="multiCount" id="multiCount" value="0" min="0" onchange="updateTotal()" />
                    </div>
                    <div class="question-item">
                        <div class="icon">✔️</div>
                        <div class="label">判断题</div>
                        <input type="number" name="judgeCount" id="judgeCount" value="0" min="0" onchange="updateTotal()" />
                    </div>
                    <div class="question-item">
                        <div class="icon">✏️</div>
                        <div class="label">填空题</div>
                        <input type="number" name="fillCount" id="fillCount" value="0" min="0" onchange="updateTotal()" />
                    </div>
                </div>
                <div class="question-item total" style="margin-top: 16px;">
                    <div class="icon">📊</div>
                    <div class="label">题目总数</div>
                    <input type="number" id="totalCount" value="0" readonly style="background: rgba(102,126,234,0.1); font-weight: 700;" />
                    <div class="total-label">题目总数应大于0</div>
                </div>
                
                <!-- 难度分布 -->
                <div class="difficulty-section">
                    <label style="display: block; margin-bottom: 12px; color: #34495e; font-weight: 600;">🎯 难度分布（可不填，系统自动分配）</label>
                    <div class="difficulty-grid">
                        <div class="difficulty-item easy">
                            <span class="badge">简单</span>
                            <input type="number" name="easyCount" id="easyCount" placeholder="%" min="0" max="100" value="" />
                        </div>
                        <div class="difficulty-item medium">
                            <span class="badge">中等</span>
                            <input type="number" name="mediumCount" id="mediumCount" placeholder="%" min="0" max="100" value="" />
                        </div>
                        <div class="difficulty-item hard">
                            <span class="badge">困难</span>
                            <input type="number" name="hardCount" id="hardCount" placeholder="%" min="0" max="100" value="" />
                        </div>
                    </div>
                </div>
            </div>
            
            <!-- 考试时间配置 -->
            <div class="form-section">
                <h3>⏰ 考试时间配置</h3>
                <div class="question-grid">
                    <div class="form-group">
                        <label>考试时长（分钟）<span class="required">*</span></label>
                        <input type="number" name="duration" id="duration" placeholder="例如：90" required min="1" onchange="calculateEndTime()" />
                    </div>
                    <div class="form-group">
                        <label>开始时间 <span class="required">*</span></label>
                        <input type="datetime-local" name="startTimeStr" id="startTime" required onchange="calculateEndTime()" />
                    </div>
                </div>
                <div class="form-group">
                    <label>结束时间 <span class="required">*</span></label>
                    <input type="datetime-local" name="endTimeStr" id="endTime" required />
                    <div class="time-hint" id="timeHint">💡 系统将根据开始时间和时长自动计算结束时间</div>
                </div>
            </div>
            
            <!-- 统计摘要 -->
            <div class="summary">
                <h4>📊 组卷预览</h4>
                <div class="summary-items">
                    <div class="summary-item">
                        <div class="value" id="summaryTotal">0</div>
                        <div class="label">总题数</div>
                    </div>
                    <div class="summary-item">
                        <div class="value" id="summaryDuration">-</div>
                        <div class="label">考试时长</div>
                    </div>
                    <div class="summary-item">
                        <div class="value" id="summaryScore">-</div>
                        <div class="label">预计总分</div>
                    </div>
                </div>
            </div>
            
            <!-- 按钮组 -->
            <div class="btn-group">
                <button type="submit" class="btn btn-primary" id="submitBtn">🚀 一键生成试卷</button>
                <a href="<s:url action='list' namespace='/paper'/>" class="btn btn-secondary">取消返回</a>
            </div>
        </s:form>
    </div>
    
    <script>
        // 预设方案配置
        const presets = {
            small: { single: 10, multi: 5, judge: 3, fill: 2, duration: 30 },
            medium: { single: 25, multi: 10, judge: 10, fill: 5, duration: 90 },
            large: { single: 50, multi: 20, judge: 20, fill: 10, duration: 120 },
            custom: { single: 0, multi: 0, judge: 0, fill: 0, duration: 60 }
        };
        
        // 应用预设方案
        function applyPreset(preset) {
            const config = presets[preset];
            document.getElementById('singleCount').value = config.single;
            document.getElementById('multiCount').value = config.multi;
            document.getElementById('judgeCount').value = config.judge;
            document.getElementById('fillCount').value = config.fill;
            document.getElementById('duration').value = config.duration;
            
            // 更新样式
            document.querySelectorAll('.preset-card').forEach(card => card.classList.remove('selected'));
            event.target.closest('.preset-card').classList.add('selected');
            
            // 自动计算结束时间
            calculateEndTime();
            updateTotal();
            
            // 显示提示
            if (preset !== 'custom') {
                const presetNames = { small: '小测', medium: '单元测试', large: '期中/期末' };
                alert('已应用"' + presetNames[preset] + '"预设方案！您仍可自行调整各参数。');
            }
        }
        
        // 更新总题数
        function updateTotal() {
            const single = parseInt(document.getElementById('singleCount').value) || 0;
            const multi = parseInt(document.getElementById('multiCount').value) || 0;
            const judge = parseInt(document.getElementById('judgeCount').value) || 0;
            const fill = parseInt(document.getElementById('fillCount').value) || 0;
            const total = single + multi + judge + fill;
            
            document.getElementById('totalCount').value = total;
            document.getElementById('summaryTotal').textContent = total;
            
            // 更新预估总分（假设单选题2分，多选题3分，判断题1分，填空题2分）
            const estimatedScore = single * 2 + multi * 3 + judge * 1 + fill * 2;
            document.getElementById('summaryScore').textContent = estimatedScore;
        }
        
        // 计算结束时间
        function calculateEndTime() {
            const duration = parseInt(document.getElementById('duration').value);
            const startTimeInput = document.getElementById('startTime');
            const endTimeInput = document.getElementById('endTime');
            const timeHint = document.getElementById('timeHint');
            
            if (duration && startTimeInput.value) {
                const startTime = new Date(startTimeInput.value);
                const endTime = new Date(startTime.getTime() + duration * 60 * 1000);
                
                // 格式化时间为 datetime-local 格式
                const year = endTime.getFullYear();
                const month = String(endTime.getMonth() + 1).padStart(2, '0');
                const day = String(endTime.getDate()).padStart(2, '0');
                const hours = String(endTime.getHours()).padStart(2, '0');
                const minutes = String(endTime.getMinutes()).padStart(2, '0');
                
                endTimeInput.value = `${year}-${month}-${day}T${hours}:${minutes}`;
                
                // 显示提示
                timeHint.classList.add('show');
                document.getElementById('summaryDuration').textContent = duration + '分钟';
                
                // 3秒后隐藏提示
                setTimeout(() => {
                    timeHint.classList.remove('show');
                }, 3000);
            }
        }
        
        // 表单验证
        document.getElementById('paperForm').addEventListener('submit', function(e) {
            const total = parseInt(document.getElementById('totalCount').value) || 0;
            const duration = document.getElementById('duration').value;
            const startTime = document.getElementById('startTime').value;
            const endTime = document.getElementById('endTime').value;
            const paperName = document.getElementById('paperName').value.trim();
            
            if (!paperName) {
                alert('请输入试卷名称！');
                e.preventDefault();
                return;
            }
            
            if (total === 0) {
                alert('请至少设置一道题目！');
                e.preventDefault();
                return;
            }
            
            if (!duration) {
                alert('请输入考试时长！');
                e.preventDefault();
                return;
            }
            
            if (!startTime || !endTime) {
                alert('请设置考试开始和结束时间！');
                e.preventDefault();
                return;
            }
            
            // 确认生成
            const confirmMsg = `确认生成试卷？\n\n试卷名称：${paperName}\n题目总数：${total}题\n考试时长：${duration}分钟\n\n点击"确定"开始生成...`;
            if (!confirm(confirmMsg)) {
                e.preventDefault();
            }
        });
        
        // 页面加载时设置默认开始时间
        window.addEventListener('DOMContentLoaded', function() {
            // 设置默认开始时间为当前时间后1小时
            const now = new Date();
            now.setHours(now.getHours() + 1);
            now.setMinutes(0);
            const year = now.getFullYear();
            const month = String(now.getMonth() + 1).padStart(2, '0');
            const day = String(now.getDate()).padStart(2, '0');
            const hours = String(now.getHours()).padStart(2, '0');
            const minutes = String(now.getMinutes()).padStart(2, '0');
            document.getElementById('startTime').value = `${year}-${month}-${day}T${hours}:${minutes}`;
        });
    </script>
</body>
</html>
