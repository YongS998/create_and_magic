# Create & Magic - 游戏记录管理

一个面向《创造与魔法》玩家的精简游戏记录工具，目前包含传说任务、角色管理、熔炉工坊与便签本。

## 功能特性

- **传说任务** - 记录每日传说任务，按角色/日期统计，支持派遣期与月度概率分析
- **角色管理** - 管理游戏角色及其派遣期
- **熔炉工坊** - 管理熔炉分类，记录各熔炉的熔炼材料与燃料消耗
- **便签本** - 记录个人便签
- **菜单设置** - 可对传说任务、熔炉工坊、角色管理模块分别开关查看/写入权限
- **用户系统** - 支持注册、登录（Sa-Token JWT），多用户数据隔离
- **主题切换** - 深色 / 浅色主题
- **数据可视化** - 基于 ECharts 的传说任务统计图表

> 已移除：金币记账、历史记录、游戏目标、宠物之心、钓鱼机器人（诱饵球配方、机器人位置、钓鱼记录）、战斗复盘（错误记录）。已有数据库中的旧表和历史数据不会自动删除。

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
│   │   ├── static/           # 前端构建产物
│   │   ├── application.yml
│   │   ├── application-dev.yml
│   │   └── application-prod.yml
│   └── pom.xml
├── frontend/                 # Vue 前端
│   ├── src/
│   │   ├── views/            # 页面组件
│   │   ├── router/           # 路由配置
│   │   ├── utils/            # 工具函数
│   │   └── App.vue
│   └── package.json
└── .gitignore
```

## 快速开始

### 环境要求

- JDK 17+
- Maven 3.6+
- Node.js 18+
- MySQL 8.0+

### 1. 初始化数据库

创建 MySQL 数据库并执行初始化脚本，脚本会创建当前功能所需的全部表：

```sql
-- 脚本位于 backend/src/main/resources/sql/init.sql
source backend/src/main/resources/sql/init.sql
```

旧数据库升级时按需执行 `backend/src/main/resources/sql/` 下仍然保留的迁移脚本。

### 2. 配置后端

开发环境配置在 `backend/src/main/resources/application-dev.yml`（默认连接本机 MySQL），按需修改数据库连接信息即可。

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

## 页面预览

| 页面 | 说明 |
|------|------|
| 首页 | 工作台快捷入口 |
| 传说任务 | 传说任务每日记录、统计与月度概率分析 |
| 角色管理 | 游戏角色与派遣期管理 |
| 熔炉分类 | 管理熔炉类型（魔法熔炉、普通熔炉、采集工厂等） |
| 熔炉时间 | 按分类管理各熔炉的熔炼材料与燃料消耗记录 |
| 便签本 | 个人便签记录 |
| 菜单设置 | 按模块开关查看/写入权限 |
