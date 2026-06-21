# OnlineExamSystem - 在线考试系统

基于 Java EE 的在线考试系统，支持教师管理题目和试卷，学生参加考试。

## 📋 项目简介

在线考试系统是一个基于 Struts2 + Hibernate + MySQL 的企业级 Java Web 应用，提供完整的考试流程管理功能。

## ✨ 功能特性

### 教师端功能
- 👨‍🏫 **用户管理**：教师登录、密码修改
- 📝 **题目管理**：题目列表、添加、编辑、删除题目
- 📄 **试卷管理**：创建试卷、手动选题、随机组卷、发布试卷
- 📊 **成绩管理**：查看学生成绩、成绩统计分析

### 学生端功能
- 👨‍🎓 **用户登录**：学生登录系统
- 📚 **考试列表**：查看可参加的考试
- 🖋️ **在线答题**：计时答题、自动保存、提交试卷
- 📈 **成绩查询**：查看考试成绩和答题详情

## 🛠️ 技术栈

| 分类 | 技术 | 版本 |
| :--- | :--- | :--- |
| 语言 | Java | 8+ |
| 框架 | Struts2 | 2.5.26 |
| ORM | Hibernate | 5.4.x |
| 数据库 | MySQL | 8.0+ |
| 构建工具 | Maven | 3.8.x |
| 服务器 | Tomcat | 7.0+ |

## 📁 项目结构

```
OnlineExamSystem/
├── src/
│   └── main/
│       ├── java/
│       │   └── com/exam/
│       │       ├── action/          # Struts2 Action 控制器
│       │       ├── service/         # 业务逻辑层
│       │       ├── dao/             # 数据访问层
│       │       ├── entity/          # 实体类
│       │       ├── interceptor/     # 拦截器
│       │       └── util/            # 工具类
│       ├── resources/
│       │   ├── struts.xml           # Struts2 配置
│       │   ├── hibernate.cfg.xml    # Hibernate 配置
│       │   └── log4j2.xml           # 日志配置
│       └── webapp/
│           ├── login.jsp            # 登录页面
│           ├── teacher/             # 教师端页面
│           ├── student/             # 学生端页面
│           └── WEB-INF/
│               └── web.xml          # Web 应用配置
├── pom.xml                          # Maven 配置
└── README.md                        # 项目说明
```

## 🚀 快速开始

### 环境要求

- JDK 8 或更高版本
- Maven 3.8+
- MySQL 8.0+
- Tomcat 7.0+

### 安装步骤

1. **克隆项目**
```bash
git clone https://github.com/goossduck/OnlineExamSystem.git
cd OnlineExamSystem
```

2. **创建数据库**
```sql
CREATE DATABASE online_exam_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
```

3. **配置数据库连接**

修改 `src/main/resources/hibernate.cfg.xml`：
```xml
<property name="hibernate.connection.url">jdbc:mysql://localhost:3306/online_exam_db</property>
<property name="hibernate.connection.username">your_username</property>
<property name="hibernate.connection.password">your_password</property>
```

4. **构建项目**
```bash
mvn clean package -DskipTests
```

5. **部署运行**

将生成的 `OnlineExamSystem.war` 部署到 Tomcat 的 `webapps` 目录，启动 Tomcat 服务器。

### 访问地址

- **登录页面**: http://localhost:8080/OnlineExamSystem/login.jsp

### 测试账号

| 角色 | 用户名 | 密码 |
| :--- | :--- | :--- |
| 教师 | teacher | 123456 |
| 学生 | student | 123456 |

## 📝 使用说明

### 教师登录流程
1. 访问登录页面
2. 输入用户名 `teacher` 和密码 `123456`
3. 登录成功后进入题目管理页面
4. 可以管理题目、创建试卷、查看成绩

### 学生考试流程
1. 访问登录页面
2. 输入用户名 `student` 和密码 `123456`
3. 登录成功后进入考试列表页面
4. 选择考试开始答题
5. 完成答题后提交试卷

## 🔧 开发说明

### 开发环境配置

1. 导入项目到 Eclipse 或 IntelliJ IDEA
2. 配置 Tomcat 服务器
3. 添加 MySQL 数据源
4. 运行项目

### 代码规范

- 遵循 Java 代码规范
- 使用驼峰命名法
- 添加必要的注释
- 异常处理规范

## 📄 许可证

MIT License

## 🤝 贡献

欢迎提交 Issue 和 Pull Request！

## 📞 联系方式

如有问题或建议，请通过以下方式联系：

- GitHub: [goossduck](https://github.com/goossduck)

---

*项目持续开发中，欢迎关注！*
