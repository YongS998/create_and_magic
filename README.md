# Create & Magic - 金币记账与游戏目标管理

一个面向《创造与魔法》玩家的综合管理工具，支持金币记账、游戏目标追踪、传说任务统计、宠物之心记录和熔炉工厂管理。

## 功能特性

- **金币记账** - 记录每日金币收支，支持历史查询和趋势图表
- **游戏目标** - 追踪开礼盒/攒物资目标，自动计算进度和所需金币
- **传说任务** - 记录每日传说任务完成情况，按角色和日期统计
- **宠物之心** - 记录宠物之心获取情况，支持多角色统计
- **熔炉工厂** - 管理熔炉分类，记录各熔炉熔炼材料所需的燃料消耗
- **数据可视化** - 基于 ECharts 的图表展示，直观了解数据趋势
- **用户系统** - 支持注册、登录，多用户数据隔离

## 技术栈

### 后端

- Java 17
- Spring Boot 3.2.4
- MyBatis-Plus
- MySQL
- Sa-Token（认证鉴权）

### 前端

- Vue 3
- TypeScript
- Vite
- Naive UI（组件库）
- ECharts（图表）
- Axios（HTTP 请求）

## 项目结构

```
create_and_magic/
├── backend/                  # Spring Boot 后端
│   ├── src/main/java/com/createmagic/cointracker/
│   │   ├── config/           # 配置类
│   │   ├── controller/       # 控制器
│   │   ├── dto/              # 数据传输对象
│   │   ├── entity/           # 实体类
│   │   ├── mapper/           # MyBatis Mapper
│   │   └── service/          # 业务逻辑
│   ├── src/main/resources/
│   │   ├── sql/init.sql      # 数据库初始化脚本
│   │   └── application.yml   # 应用配置
│   └── pom.xml
├── frontend/                 # Vue 前端
│   ├── src/
│   │   ├── views/            # 页面组件
│   │   ├── router/           # 路由配置
│   │   ├── utils/            # 工具函数
│   │   └── App.vue
│   └── package.json
├── start.bat                 # 一键启动脚本
├── stop.bat                  # 一键停止脚本
└── .gitignore
```

## 快速开始

### 环境要求

- JDK 17+
- Maven 3.6+
- Node.js 18+
- MySQL 8.0+

### 1. 初始化数据库

创建 MySQL 数据库并执行初始化脚本：

```sql
-- 脚本位于 backend/src/main/resources/sql/init.sql
source backend/src/main/resources/sql/init.sql
```

### 2. 配置后端

修改 `backend/src/main/resources/application.yml` 中的数据库连接信息：

```yaml
spring:
  datasource:
    url: jdbc:mysql://localhost:3306/create_and_magic?useUnicode=true&characterEncoding=utf8&useSSL=false&serverTimezone=Asia/Shanghai
    username: your_username
    password: your_password
```

### 3. 启动后端

```bash
cd backend
mvn spring-boot:run
```

后端服务运行在 http://localhost:8080

### 环境变量

- `SA_TOKEN_JWT_SECRET`：JWT 签名密钥。`prod` 配置必须设置；`dev` 未设置时每次启动随机生成（重启后需重新登录）。
- `DB_USERNAME` / `DB_PASSWORD`：`prod` 配置的数据库账号和密码。
- `SPRING_PROFILES_ACTIVE`：默认 `dev`，生产环境请设置为 `prod`。

### 4. 启动前端

```bash
cd frontend
npm install
npm run dev
```

前端服务运行在 http://localhost:5173

### 一键启动（Windows）

直接运行项目根目录下的 `start.bat` 即可同时启动前后端服务。

## 页面预览

| 页面 | 说明 |
|------|------|
| 首页 | 用户信息总览、金币余额、每日收支图表 |
| 记账 | 金币收支快速录入 |
| 历史记录 | 金币变动历史列表 |
| 游戏目标 | 礼盒/物资目标管理，进度追踪 |
| 传说任务 | 传说任务每日记录与统计 |
| 宠物之心 | 宠物之心获取记录与统计 |
| 熔炉分类 | 管理熔炉类型（魔法熔炉、普通熔炉、采集工厂等） |
| 熔炉时间 | 按分类归档管理各熔炉的燃料消耗记录 |
