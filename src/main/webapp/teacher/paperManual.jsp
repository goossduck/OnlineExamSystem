<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="s" uri="/struts-tags" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>手动组卷 - 在线考试系统</title>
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
        
        /* 标题 */
        .header {
            text-align: center;
            margin-bottom: 30px;
        }
        .header h1 { color: #2c3e50; font-size: 28px; font-weight: 700; margin-bottom: 8px; }
        .header p { color: #7f8c8d; font-size: 14px; }
        
        /* 布局 */
        .layout {
            display: grid;
            grid-template-columns: 1fr 400px;
            gap: 30px;
        }
        
        /* 题目库面板 */
        .question-bank {
            background: #fafbfc;
            border-radius: 12px;
            padding: 24px;
        }
        .question-bank h3 { color: #34495e; font-size: 18px; margin-bottom: 20px; }
        
        /* 筛选器 */
        .filters {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(150px, 1fr));
            gap: 12px;
            margin-bottom: 20px;
        }
        .filter-group { }
        .filter-group label { display: block; font-size: 13px; color: #7f8c8d; margin-bottom: 6px; }
        .filter-group select {
            width: 100%;
            padding: 10px 12px;
            border: 2px solid #e8ecf0;
            border-radius: 8px;
            font-size: 14px;
            background: white;
        }
        .filter-group select:focus {
            outline: none;
            border-color: #667eea;
        }
        
        /* 搜索框 */
        .search-box {
            margin-bottom: 20px;
        }
        .search-box input {
            width: 100%;
            padding: 12px 16px;
            border: 2px solid #e8ecf0;
            border-radius: 8px;
            font-size: 14px;
        }
        .search-box input:focus {
            outline: none;
            border-color: #667eea;
        }
        
        /* 题目列表 */
        .question-list {
            max-height: 500px;
            overflow-y: auto;
        }
        .question-item {
            background: white;
            border: 2px solid #e8ecf0;
            border-radius: 10px;
            padding: 16px;
            margin-bottom: 12px;
            cursor: pointer;
            transition: all 0.3s ease;
        }
        .question-item:hover { border-color: #667eea; }
        .question-item.selected {
            border-color: #667eea;
            background: linear-gradient(135deg, rgba(102,126,234,0.1), rgba(118,75,162,0.1));
        }
        .question-item .header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 10px;
            text-align: left;
        }
        .question-item .type-badge {
            padding: 4px 12px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: 600;
        }
        .type-badge.single { background: #3498db; color: white; }
        .type-badge.multi { background: #9b59b6; color: white; }
        .type-badge.judge { background: #27ae60; color: white; }
        .type-badge.fill { background: #e67e22; color: white; }
        .question-item .difficulty {
            font-size: 12px;
            padding: 3px 8px;
            border-radius: 4px;
        }
        .difficulty.easy { background: #d4edda; color: #155724; }
        .difficulty.medium { background: #fff3cd; color: #856404; }
        .difficulty.hard { background: #f8d7da; color: #721c24; }
        .question-item .content {
            font-size: 14px;
            color: #2c3e50;
            line-height: 1.6;
            margin-bottom: 10px;
        }
        .question-item .meta {
            display: flex;
            gap: 16px;
            font-size: 12px;
            color: #95a5a6;
        }
        .question-item .checkbox {
            position: absolute;
            top: 16px;
            right: 16px;
            width: 24px;
            height: 24px;
            border: 2px solid #e8ecf0;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 14px;
            transition: all 0.3s ease;
        }
        .question-item.selected .checkbox {
            background: #667eea;
            border-color: #667eea;
            color: white;
        }
        
        /* 试卷预览面板 */
        .paper-preview {
            background: #fafbfc;
            border-radius: 12px;
            padding: 24px;
            position: sticky;
            top: 20px;
        }
        .paper-preview h3 { color: #34495e; font-size: 18px; margin-bottom: 20px; }
        
        /* 试卷信息 */
        .paper-info {
            margin-bottom: 20px;
        }
        .paper-info .form-group {
            margin-bottom: 16px;
        }
        .paper-info label {
            display: block;
            font-size: 13px;
            color: #7f8c8d;
            margin-bottom: 6px;
        }
        .paper-info input {
            width: 100%;
            padding: 10px 12px;
            border: 2px solid #e8ecf0;
            border-radius: 8px;
            font-size: 14px;
        }
        .paper-info input:focus {
            outline: none;
            border-color: #667eea;
        }
        
        /* 已选题目列表 */
        .selected-questions {
            max-height: 300px;
            overflow-y: auto;
            margin-bottom: 20px;
        }
        .selected-item {
            background: white;
            border: 2px solid #e8ecf0;
            border-radius: 8px;
            padding: 12px;
            margin-bottom: 8px;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        .selected-item .order {
            background: #667eea;
            color: white;
            width: 28px;
            height: 28px;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 12px;
            font-weight: 600;
            margin-right: 10px;
        }
        .selected-item .info { flex: 1; }
        .selected-item .title {
            font-size: 13px;
            color: #2c3e50;
            overflow: hidden;
            text-overflow: ellipsis;
            white-space: nowrap;
            max-width: 200px;
        }
        .selected-item .score {
            font-size: 12px;
            color: #7f8c8d;
        }
        .selected-item .remove {
            color: #e74c3c;
            cursor: pointer;
            font-size: 18px;
            margin-left: 10px;
        }
        .selected-item .remove:hover { color: #c0392b; }
        
        .selected-item .move-btn {
            color: #7f8c8d;
            cursor: pointer;
            font-size: 16px;
            padding: 4px 8px;
        }
        .selected-item .move-btn:hover { color: #667eea; }
        
        /* 统计摘要 */
        .summary {
            background: linear-gradient(135deg, rgba(102,126,234,0.1), rgba(118,75,162,0.1));
            border: 2px solid rgba(102,126,234,0.3);
            padding: 16px;
            border-radius: 10px;
            margin-bottom: 20px;
        }
        .summary-items {
            display: grid;
            grid-template-columns: repeat(2, 1fr);
            gap: 12px;
        }
        .summary-item { text-align: center; }
        .summary-item .value { font-size: 20px; font-weight: 700; color: #2c3e50; }
        .summary-item .label { font-size: 11px; color: #7f8c8d; margin-top: 4px; }
        
        /* 按钮 */
        .btn-group { display: flex; flex-direction: column; gap: 10px; }
        .btn {
            padding: 12px 20px;
            border: none;
            border-radius: 8px;
            font-size: 14px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
            text-align: center;
        }
        .btn-primary {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
        }
        .btn-primary:hover { transform: translateY(-2px); box-shadow: 0 8px 20px rgba(102,126,234,0.4); }
        .btn-primary:disabled { opacity: 0.6; cursor: not-allowed; transform: none; }
        .btn-secondary {
            background: #e8ecf0;
            color: #7f8c8d;
        }
        .btn-secondary:hover { background: #dde1e6; }
        .btn-danger {
            background: #fee;
            color: #e74c3c;
        }
        .btn-danger:hover { background: #fdd; }
        
        /* 空状态 */
        .empty-state {
            text-align: center;
            padding: 40px 20px;
            color: #95a5a6;
        }
        .empty-state .icon { font-size: 48px; margin-bottom: 16px; }
        .empty-state .text { font-size: 14px; }
        
        /* 提示 */
        .hint {
            background: #f8f9fa;
            border-left: 4px solid #667eea;
            padding: 12px 16px;
            border-radius: 6px;
            margin-bottom: 20px;
            font-size: 13px;
            color: #64748b;
        }
        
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
        
        /* 批量设置分值 */
        .batch-score {
            display: flex;
            gap: 10px;
            margin-bottom: 16px;
        }
        .batch-score input {
            flex: 1;
            padding: 10px;
            border: 2px solid #e8ecf0;
            border-radius: 8px;
            font-size: 14px;
        }
        .batch-score button {
            padding: 10px 20px;
            background: #667eea;
            color: white;
            border: none;
            border-radius: 8px;
            cursor: pointer;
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
                <a href="<s:url action='list' namespace='/paper'/>">试卷管理</a>
                <a href="<s:url action='teacherList' namespace='/score'/>">成绩管理</a>
                <a href="<s:url action='logout' namespace='/user'/>">退出登录</a>
            </div>
        </div>
        
        <!-- 标题 -->
        <div class="header">
            <h1>📝 手动组卷</h1>
            <p>从题库中选择题目，自由组合试卷内容</p>
        </div>
        
        <!-- 错误提示 -->
        <s:if test="message != null && message != ''">
            <div class="error-message"><s:property value="message" /></div>
        </s:if>
        
        <!-- 提示 -->
        <div class="hint">
            💡 <strong>使用提示：</strong>从左侧题目库中选择题目，题目将自动添加到右侧试卷预览中，支持拖拽调整顺序。
        </div>
        
        <!-- 主布局 -->
        <div class="layout">
            <!-- 题目库面板 -->
            <div class="question-bank">
                <h3>📚 题库浏览</h3>
                
                <!-- 筛选器 -->
                <div class="filters">
                    <div class="filter-group">
                        <label>题型</label>
                        <select id="typeFilter" onchange="filterQuestions()">
                            <option value="">全部题型</option>
                            <option value="1">单选题</option>
                            <option value="2">多选题</option>
                            <option value="3">判断题</option>
                            <option value="4">填空题</option>
                        </select>
                    </div>
                    <div class="filter-group">
                        <label>难度</label>
                        <select id="difficultyFilter" onchange="filterQuestions()">
                            <option value="">全部难度</option>
                            <option value="easy">简单</option>
                            <option value="medium">中等</option>
                            <option value="hard">困难</option>
                        </select>
                    </div>
                    <div class="filter-group">
                        <label>科目</label>
                        <select id="subjectFilter" onchange="filterQuestions()">
                            <option value="">全部科目</option>
                            <option value="Java">Java</option>
                            <option value="数据库">数据库</option>
                            <option value="计算机网络">计算机网络</option>
                            <option value="数据结构">数据结构</option>
                        </select>
                    </div>
                </div>
                
                <!-- 搜索框 -->
                <div class="search-box">
                    <input type="text" id="searchInput" placeholder="🔍 搜索题目内容..." oninput="filterQuestions()" />
                </div>
                
                <!-- 题目列表 -->
                <div class="question-list" id="questionList">
                    <s:iterator value="questions" status="st">
                        <div class="question-item" data-id="<s:property value='id' />" data-type="<s:property value='type' />" data-difficulty="<s:property value='difficulty' />" data-subject="<s:property value='subject' />" onclick="toggleQuestion(this)">
                            <div class="checkbox">✓</div>
                            <div class="header">
                                <span class="type-badge <s:if test="type==1">single</s:if><s:elseif test="type==2">multi</s:elseif><s:elseif test="type==3">judge</s:elseif><s:else>fill</s:else>">
                                    <s:if test="type==1">单选题</s:if>
                                    <s:elseif test="type==2">多选题</s:elseif>
                                    <s:elseif test="type==3">判断题</s:elseif>
                                    <s:else>填空题</s:else>
                                </span>
                                <span class="difficulty <s:property value='difficulty' />"><s:property value='difficulty' /></span>
                            </div>
                            <div class="content"><s:property value='title' /></div>
                            <div class="meta">
                                <span>📚 <s:property value='subject' /></span>
                                <span>⭐ <s:property value='difficulty' /></span>
                                <span>📊 <s:property value='score' />分</span>
                            </div>
                        </div>
                    </s:iterator>
                    
                    <s:if test="questions == null || questions.isEmpty()">
                        <div class="empty-state">
                            <div class="icon">📭</div>
                            <div class="text">题库中暂无题目，请先添加题目</div>
                        </div>
                    </s:if>
                </div>
            </div>
            
            <!-- 试卷预览面板 -->
            <div class="paper-preview">
                <h3>📋 试卷预览</h3>
                
                <s:form action="saveManual" namespace="/paper" method="post" id="paperForm">
                    <!-- 试卷信息 -->
                    <div class="paper-info">
                        <div class="form-group">
                            <label>试卷名称 <span style="color:red">*</span></label>
                            <input type="text" name="paperName" id="paperName" placeholder="输入试卷名称" required />
                        </div>
                        <div class="form-group">
                            <label>考试时长（分钟）<span style="color:red">*</span></label>
                            <input type="number" name="duration" id="duration" placeholder="如：90" required min="1" />
                        </div>
                        <div class="form-group">
                            <label>开始时间</label>
                            <input type="datetime-local" name="startTimeStr" id="startTime" />
                        </div>
                        <div class="form-group">
                            <label>结束时间</label>
                            <input type="datetime-local" name="endTimeStr" id="endTime" />
                        </div>
                    </div>
                    
                    <!-- 批量设置分值 -->
                    <div class="batch-score">
                        <input type="number" id="batchScoreInput" placeholder="批量设置分值" min="0" />
                        <button type="button" onclick="setBatchScore()">应用</button>
                    </div>
                    
                    <!-- 已选题目列表 -->
                    <div class="selected-questions" id="selectedQuestions">
                        <div class="empty-state">
                            <div class="icon">🖱️</div>
                            <div class="text">点击左侧题目添加</div>
                        </div>
                    </div>
                    
                    <!-- 统计摘要 -->
                    <div class="summary">
                        <div class="summary-items">
                            <div class="summary-item">
                                <div class="value" id="totalCount">0</div>
                                <div class="label">题目数</div>
                            </div>
                            <div class="summary-item">
                                <div class="value" id="totalScore">0</div>
                                <div class="label">总分</div>
                            </div>
                            <div class="summary-item">
                                <div class="value" id="singleCount">0</div>
                                <div class="label">单选题</div>
                            </div>
                            <div class="summary-item">
                                <div class="value" id="multiCount">0</div>
                                <div class="label">多选题</div>
                            </div>
                        </div>
                    </div>
                    
                    <!-- 隐藏字段存储已选题目 -->
                    <input type="hidden" name="selectedQuestions" id="selectedQuestionsInput" value="" />
                    
                    <!-- 按钮组 -->
                    <div class="btn-group">
                        <button type="submit" class="btn btn-primary" id="generateBtn" onclick="return prepareSubmit()">🚀 生成试卷</button>
                        <button type="button" class="btn btn-danger" onclick="clearSelection()">🗑️ 清空已选</button>
                        <a href="<s:url action='list' namespace='/paper'/>" class="btn btn-secondary">取消返回</a>
                    </div>
                </s:form>
            </div>
        </div>
    </div>
    
    <script>
        // 已选题目
        let selectedQuestions = [];
        
        // 题型名称映射
        const typeNames = { 1: '单选题', 2: '多选题', 3: '判断题', 4: '填空题' };
        
        // 切换题目选择
        function toggleQuestion(element) {
            const id = element.dataset.id;
            const type = element.dataset.type;
            const title = element.querySelector('.content').textContent;
            const difficulty = element.dataset.difficulty;
            const subject = element.dataset.subject;
            
            // 查找是否已选
            const index = selectedQuestions.findIndex(q => q.id === id);
            
            if (index > -1) {
                // 取消选择
                selectedQuestions.splice(index, 1);
                element.classList.remove('selected');
            } else {
                // 添加选择
                selectedQuestions.push({
                    id: id,
                    type: type,
                    title: title,
                    difficulty: difficulty,
                    subject: subject,
                    score: 2 // 默认分值
                });
                element.classList.add('selected');
            }
            
            updateSelectedList();
        }
        
        // 更新已选题目列表
        function updateSelectedList() {
            const container = document.getElementById('selectedQuestions');
            
            if (selectedQuestions.length === 0) {
                container.innerHTML = `
                    <div class="empty-state">
                        <div class="icon">🖱️</div>
                        <div class="text">点击左侧题目添加</div>
                    </div>
                `;
            } else {
                let html = '';
                selectedQuestions.forEach((q, index) => {
                    html += `
                        <div class="selected-item" data-id="${q.id}">
                            <div class="order">${index + 1}</div>
                            <div class="info">
                                <div class="title">${typeNames[q.type]} - ${q.title.substring(0, 30)}...</div>
                                <div class="score">分值：<input type="number" value="${q.score}" min="0" onchange="updateScore('${q.id}', this.value)" style="width: 50px; padding: 2px 6px; border: 1px solid #e8ecf0; border-radius: 4px;" /></div>
                            </div>
                            <span class="move-btn" onclick="moveUp(${index})" title="上移">↑</span>
                            <span class="move-btn" onclick="moveDown(${index})" title="下移">↓</span>
                            <span class="remove" onclick="removeQuestion('${q.id}')" title="移除">×</span>
                        </div>
                    `;
                });
                container.innerHTML = html;
            }
            
            updateSummary();
        }
        
        // 更新分值
        function updateScore(id, value) {
            const question = selectedQuestions.find(q => q.id === id);
            if (question) {
                question.score = parseInt(value) || 0;
                updateSummary();
            }
        }
        
        // 上移题目
        function moveUp(index) {
            if (index > 0) {
                const temp = selectedQuestions[index];
                selectedQuestions[index] = selectedQuestions[index - 1];
                selectedQuestions[index - 1] = temp;
                updateSelectedList();
                updateQuestionBankSelection();
            }
        }
        
        // 下移题目
        function moveDown(index) {
            if (index < selectedQuestions.length - 1) {
                const temp = selectedQuestions[index];
                selectedQuestions[index] = selectedQuestions[index + 1];
                selectedQuestions[index + 1] = temp;
                updateSelectedList();
                updateQuestionBankSelection();
            }
        }
        
        // 移除题目
        function removeQuestion(id) {
            const index = selectedQuestions.findIndex(q => q.id === id);
            if (index > -1) {
                selectedQuestions.splice(index, 1);
                updateSelectedList();
                updateQuestionBankSelection();
            }
        }
        
        // 清空选择
        function clearSelection() {
            if (confirm('确定要清空所有已选题目吗？')) {
                selectedQuestions = [];
                updateSelectedList();
                updateQuestionBankSelection();
            }
        }
        
        // 批量设置分值
        function setBatchScore() {
            const score = parseInt(document.getElementById('batchScoreInput').value);
            if (isNaN(score) || score < 0) {
                alert('请输入有效的分值！');
                return;
            }
            
            selectedQuestions.forEach(q => q.score = score);
            updateSelectedList();
        }
        
        // 更新题目库选择状态
        function updateQuestionBankSelection() {
            document.querySelectorAll('.question-item').forEach(item => {
                const id = item.dataset.id;
                if (selectedQuestions.some(q => q.id === id)) {
                    item.classList.add('selected');
                } else {
                    item.classList.remove('selected');
                }
            });
        }
        
        // 更新统计摘要
        function updateSummary() {
            const total = selectedQuestions.length;
            const totalScore = selectedQuestions.reduce((sum, q) => sum + q.score, 0);
            const single = selectedQuestions.filter(q => q.type === '1').length;
            const multi = selectedQuestions.filter(q => q.type === '2').length;
            
            document.getElementById('totalCount').textContent = total;
            document.getElementById('totalScore').textContent = totalScore;
            document.getElementById('singleCount').textContent = single;
            document.getElementById('multiCount').textContent = multi;
        }
        
        // 筛选题目
        function filterQuestions() {
            const typeFilter = document.getElementById('typeFilter').value;
            const difficultyFilter = document.getElementById('difficultyFilter').value;
            const subjectFilter = document.getElementById('subjectFilter').value;
            const searchText = document.getElementById('searchInput').value.toLowerCase();
            
            document.querySelectorAll('.question-item').forEach(item => {
                const type = item.dataset.type;
                const difficulty = item.dataset.difficulty;
                const subject = item.dataset.subject;
                const content = item.querySelector('.content').textContent.toLowerCase();
                
                const matchType = !typeFilter || type === typeFilter;
                const matchDifficulty = !difficultyFilter || difficulty === difficultyFilter;
                const matchSubject = !subjectFilter || subject === subjectFilter;
                const matchSearch = !searchText || content.includes(searchText);
                
                if (matchType && matchDifficulty && matchSubject && matchSearch) {
                    item.style.display = 'block';
                } else {
                    item.style.display = 'none';
                }
            });
        }
        
        // 准备提交
        function prepareSubmit() {
            // 验证
            const paperName = document.getElementById('paperName').value.trim();
            const duration = document.getElementById('duration').value;
            
            if (!paperName) {
                alert('请输入试卷名称！');
                return false;
            }
            
            if (!duration || parseInt(duration) <= 0) {
                alert('请输入有效的考试时长！');
                return false;
            }
            
            if (selectedQuestions.length === 0) {
                alert('请至少选择一道题目！');
                return false;
            }
            
            // 设置隐藏字段
            document.getElementById('selectedQuestionsInput').value = JSON.stringify(selectedQuestions);
            
            // 确认生成
            const confirmMsg = `确认生成试卷？\n\n试卷名称：${paperName}\n题目总数：${selectedQuestions.length}题\n总分：${selectedQuestions.reduce((sum, q) => sum + q.score, 0)}分\n考试时长：${duration}分钟\n\n点击"确定"开始生成...`;
            
            if (!confirm(confirmMsg)) {
                return false;
            }
            
            return true;
        }
        
        // 页面加载时设置默认开始时间
        window.addEventListener('DOMContentLoaded', function() {
            const now = new Date();
            now.setHours(now.getHours() + 1);
            now.setMinutes(0);
            const format = (d) => d.getFullYear() + '-' + String(d.getMonth() + 1).padStart(2, '0') + '-' + String(d.getDate()).padStart(2, '0') + 'T' + String(d.getHours()).padStart(2, '0') + ':' + String(d.getMinutes()).padStart(2, '0');
            document.getElementById('startTime').value = format(now);
        });
    </script>
</body>
</html>
