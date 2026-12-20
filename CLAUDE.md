# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

Full-stack application for tracking a game called "创造与魔法" (Create and Magic): Java/Spring Boot backend, Vue 3 + TypeScript + Vite frontend.

After the simplification, the app only keeps:

- **传说任务** (`/legendary`) — daily legendary quest records, stats, monthly probability analysis
- **角色管理** (`/character`) — game characters and dispatch periods (needed by 传说任务)
- **熔炉工坊** (`/furnace-category`, `/furnace-record`) — furnace categories and smelting/fuel records
- **便签本** (`/note`)
- 首页工作台 (`/`), 登录/注册 (`/login`), 菜单设置 (module read/write switches)

Removed modules (do not reintroduce without being asked): 金币记账/历史记录, 游戏目标, 宠物之心, 钓鱼机器人（诱饵球配方、机器人位置、钓鱼记录）, 战斗复盘（错误记录）. Existing databases keep the old tables/data untouched; `init.sql` no longer creates them.

**Database**: MySQL (schema: `create_and_magic`)
**Authentication**: SA-Token JWT (token stored in `localStorage` as `token`, sent as `Authorization: Bearer <token>`)

## Development Commands

### Backend (Spring Boot)
```bash
cd backend
# Run application (dev profile, port 8080)
mvn spring-boot:run
# Build
mvn clean package
# Compile only
mvn -DskipTests compile
```

### Frontend (Vue 3)
```bash
cd frontend
# Development server (port 5173)
npm run dev
# Production build (vue-tsc -b && vite build)
npm run build
# Type check only
vue-tsc -b
```

### Build note
- `npm run build` outputs to `frontend/dist/` (gitignored).
- The Spring Boot app serves the built UI from `backend/src/main/resources/static/`, which IS tracked. After frontend changes: rebuild, then replace the contents of `backend/src/main/resources/static/` with the contents of `frontend/dist/` (delete old hashed assets first) and commit the refreshed static files.
- There are no automated tests; verify with `mvn -DskipTests compile` and `npm run build`.

## Configuration
- `application.yml`: common config, `SPRING_PROFILES_ACTIVE` defaults to `dev`.
- `application-dev.yml`: local DB (`root` / `123456`), dev SQL logging, port 8080. `SA_TOKEN_JWT_SECRET` optional; falls back to a random UUID per startup (tokens invalidated on restart).
- `application-prod.yml`: port 10000; requires `DB_USERNAME`, `DB_PASSWORD`, `SA_TOKEN_JWT_SECRET`.
- `*.p12`, `*.crt`, `*.pem`, `*.key`, `release/`, `.reasonix/`, `frontend/dist/` are gitignored — never commit them.

## Architecture

### Backend Structure
```
backend/src/main/java/com/createmagic/cointracker/
├── CoinTrackerApplication.java     # Main entry, @MapperScan here
├── config/                         # SaTokenConfig, ModuleConfig, ModuleAccessInterceptor,
│                                   # GlobalExceptionHandler, MyMetaObjectHandler, BusinessException
├── controller/                     # AuthController, LegendaryQuestController, GameCharacterController,
│                                   # FurnaceCategoryController, FurnaceRecordController,
│                                   # UserNoteController, UserInfoController, UserModuleConfigController
├── service/                        # corresponding business logic
├── mapper/                         # MyBatis-Plus mappers
├── entity/                         # Lombok entities (logical delete via `deleted`)
└── dto/                            # plain DTOs
```

### Frontend Structure
```
frontend/src/
├── main.ts                        # App entry
├── App.vue                        # Shell: sidebar nav, theme toggle, module settings modal
├── router/index.ts                # Routes, auth guard, module access guard
├── utils/request.ts               # Axios instance (baseURL /api, Authorization header)
└── views/
    ├── Login.vue                  # Auth page
    ├── Home.vue                   # Simple workbench with quick links
    ├── Legendary.vue              # 传说任务 records, stats, monthly stats
    ├── Character.vue              # 角色管理 + 派遣期
    ├── FurnaceCategory.vue        # 熔炉分类
    ├── FurnaceRecord.vue          # 熔炉时间/熔炼记录
    ├── Note.vue                   # 便签本
    └── ModuleSettings.vue         # 模块查看/写入开关 (used in App.vue modal)
```

### Key Patterns
- Controllers use `StpUtil.getLoginIdAsLong()` for the current user; data is isolated per `user_id`.
- Entities use Lombok + MyBatis-Plus logical delete (`deleted` field).
- Frontend route auth checks `localStorage.getItem('token')`; 401 responses redirect to `/login`.
- UI library: Naive UI; charts: ECharts (Legendary.vue only).
- Tokens are sent as an `Authorization` header with the `Bearer` prefix (see `frontend/src/utils/request.ts` and `application.yml` `sa-token.token-prefix`).

### Module permission switches
- `ModuleConfig.ALL_MODULES` defines current modules: `legendary_quest` (`/api/legendary`), `furnace` (`/api/furnace`), `character` (`/api/character`).
- `ModuleAccessInterceptor` enforces per-user read/write settings (`user_module_config`); `PATH_TO_MODULE` maps API path prefixes to module codes.
- If modules change, keep these in sync: `ModuleConfig.java`, `App.vue` navGroups (`moduleCode`), `router/index.ts` `meta.moduleCode`, and `ModuleSettings.vue` `moduleDisplayList`.
- `/api/user/config/**` is excluded from module checks.

### 传说任务月度统计（派遣期）
- A character can have multiple dispatch periods (`character_dispatch_period`: `start_date` + nullable `end_date`). Stop = set `end_date`; re-enable = add a new period (never edit an old one, or historical rates change).
- API: `/api/character/dispatch-periods` (list), `/api/character/dispatch-period` (POST), `/api/character/dispatch-period/{id}` (PUT/DELETE), `/api/character/dispatch-period/batch` (batch create, skips overlapping).
- API: `/api/legendary/monthly-stats` → monthly `传说概率 = 传说数 ÷ 角色天` (角色天 = dispatched character-days); verdict compares with the average of the other months, ±30% tolerance (relaxed for small samples).
- Only characters whose dispatch period covers the quest date count in both numerator and denominator; the rest are reported as `excludedCount`.
- `Legendary.vue`: record list paginated by day-group (7/15/30 per page, client-side); stats always full-data; 月度统计 tab exports CSV (UTF-8 BOM) / Markdown.
- Only currently dispatched characters appear in the Legendary page's add dropdown; the filter dropdown lists every character.

## Database
- `backend/src/main/resources/sql/init.sql` creates all currently used tables: `furnace_category`, `furnace_record`, `game_character`, `legendary_quest`, `user_info`, `character_dispatch_period`, `user_note`, `user_module_config`.
- Kept migration scripts: `migration_add_legendary_quest_dispatched.sql`, `migration_add_character_dispatch_period.sql`, `migration_add_user_note.sql`, `user_module_config.sql`.
- The old `release/` jar, logs, backup SQL and removed-module migrations were intentionally left out of version control or deleted.
