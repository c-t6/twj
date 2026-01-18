# 仓库库存信息管理系统

## 系统介绍
这是一个完整的仓库库存信息管理系统，采用Java Web技术栈开发，支持三种权限管理。

## 技术栈
- **前端**: JavaScript + jQuery + Pintuer UI
- **后端**: Java Servlet + JDBC
- **数据库**: MySQL 8.0
- **服务器**: Tomcat 9.0
- **开发工具**: IntelliJ IDEA

## 系统功能
1. **用户登录**: 支持用户名密码登录，明文密码验证
2. **三种权限管理**:
   - 超级管理员 (role=1): 拥有所有权限
   - 仓库管理员 (role=2): 管理仓库和物品
   - 普通用户 (role=3): 仅查看权限
3. **仓库管理**: 增删改查仓库信息
4. **物品管理**: 增删改查物品库存信息，支持分页
5. **用户管理**: 增删改查用户信息（仅超级管理员）

## 数据库配置
- 数据库名: inventory_db
- 用户名: root
- 密码: 123456
- 连接地址: jdbc:mysql://localhost:3306/inventory_db

## 默认登录账号
- 超级管理员: admin / 123456
- 仓库管理员: warehouse / 123456
- 普通用户: user / 123456

## 项目结构
```
s/
├── src/com/sxt/
│   ├── controller/      # Servlet控制器
│   │   ├── LoginServlet.java
│   │   ├── WarehouseServlet.java
│   │   ├── ItemServlet.java
│   │   └── UserServlet.java
│   ├── dao/            # 数据访问层
│   │   ├── UserDao.java
│   │   ├── WarehouseDao.java
│   │   ├── ItemDao.java
│   │   └── impl/
│   ├── service/         # 业务逻辑层
│   │   ├── UserService.java
│   │   ├── WarehouseService.java
│   │   ├── ItemService.java
│   │   └── impl/
│   ├── pojo/           # 实体类
│   │   ├── User.java
│   │   ├── Warehouse.java
│   │   └── Item.java
│   └── util/           # 工具类
│       └── JDBCUtil.java
├── web/
│   ├── WEB-INF/
│   │   └── web.xml
│   ├── css/
│   │   ├── pintuer.css
│   │   └── admin.css
│   ├── js/
│   │   ├── jquery.js
│   │   └── pintuer.js
│   ├── images/
│   │   └── bg.jpg
│   ├── login.jsp
│   ├── main.jsp
│   ├── listWarehouse.jsp
│   ├── listItem.jsp
│   ├── listUser.jsp
│   ├── saveWarehouse.jsp
│   ├── saveItem.jsp
│   └── saveUser.jsp
├── lib/               # 依赖库
│   ├── servlet-api.jar
│   └── mysql-connector-java-8.0.21.jar
├── inventory_system.sql # 数据库初始化脚本
├── init_db.bat        # 数据库初始化批处理文件
├── start_tomcat.ps1   # Tomcat启动脚本
└── README.md
```

## 配置步骤

### 1. 数据库配置
1. 确保MySQL服务已启动
2. 执行数据库初始化脚本:
   - Windows: 双击运行 `init_db.bat`
   - 或手动执行: `mysql -u root -p123456 < inventory_system.sql`

### 2. IDEA项目配置
1. 打开IntelliJ IDEA
2. 选择 File -> Open -> 选择 `d:\课设\s` 目录
3. 等待项目索引完成
4. 配置项目结构:
   - File -> Project Structure -> Modules
   - 设置 Sources: `src` 目录
   - 设置 Web Resource Directories: `web` 目录
   - 设置 Dependencies: 添加 `lib` 目录下的所有JAR文件

### 3. IDEA中配置Tomcat
1. 在IDEA中配置Tomcat:
   - Run -> Edit Configurations
   - 点击 + -> Tomcat Server -> Local
   - 配置Tomcat Home: 指向 `D:\tomcat` 目录
   - 配置Deployment:
     - Artifact: 选择 `s:war exploded` (如果没有，需要先创建)
     - Application context: `/s`

### 4. 创建Artifact
1. File -> Project Structure -> Artifacts
2. 点击 + -> Web Application: Exploded -> From Modules
3. 选择 `s` 模块
4. 设置输出目录为 `D:\tomcat\webapps\s`
5. 点击 OK

### 5. 部署项目
1. 确保MySQL服务正在运行
2. 在IDEA中点击运行按钮启动Tomcat
3. 访问: `http://localhost:8080/s/login.jsp`
4. 使用默认账号登录

## 运行步骤

### 方法一：使用IDEA（推荐）
1. 确保MySQL服务正在运行
2. 在IDEA中打开项目
3. 配置Tomcat服务器（见上方配置步骤）
4. 点击运行按钮启动Tomcat
5. 访问: `http://localhost:8080/s/login.jsp`

### 方法二：手动部署到Tomcat
1. 确保MySQL服务正在运行
2. 将 `web` 目录复制到Tomcat的 `webapps/s` 目录
3. 将编译后的class文件复制到 `D:\tomcat\webapps\s\WEB-INF\classes` 目录
4. 将 `lib` 目录下的JAR文件复制到 `D:\tomcat\lib` 目录
5. 启动Tomcat: `D:\tomcat\bin\startup.bat`
6. 访问: `http://localhost:8080/s/login.jsp`

## 系统特点
- **无密码加密**: 密码以明文形式存储和验证
- **权限控制**: 基于角色的访问控制
- **响应式设计**: 支持不同屏幕尺寸
- **AJAX交互**: 异步数据加载，提升用户体验
- **分页显示**: 物品列表支持分页功能

## 注意事项
1. 确保MySQL服务已启动
2. 确保Tomcat端口8080未被占用
3. 数据库密码为明文存储，生产环境建议使用加密
4. 系统已禁用AuthFilter，登录验证由LoginServlet处理
5. 推荐使用IDEA来运行和调试项目

## 故障排除
1. **无法连接数据库**: 检查MySQL服务是否启动，检查JDBCUtil中的数据库配置
2. **登录失败**: 检查数据库中用户数据是否正确初始化
3. **页面404**: 检查Tomcat是否正确部署了项目
4. **权限错误**: 检查session中的role属性是否正确设置
5. **Tomcat启动失败**: 检查JAVA_HOME环境变量是否正确配置
6. **编译错误**: 确保lib目录下的JAR文件已正确添加到项目依赖中

## 技术支持
如有问题，请检查:
1. Tomcat日志: `D:\tomcat\logs\catalina.out`
2. IDEA控制台输出
3. 浏览器开发者工具的网络请求
4. 数据库连接: `mysql -u root -p123456 inventory_db`
