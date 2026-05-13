# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

This is a full-stack application for tracking a game called "创造与魔法" (Create and Magic). The backend is Java/Spring Boot and the frontend is Vue 3 + TypeScript + Vite.

**Database**: MySQL (schema: `create_and_magic`)
**Authentication**: SA-Token (cookie-based, token stored in `localStorage` as `token`)

## Development Commands

### Backend (Spring Boot)
```bash
cd backend
# Run application (port 8080)
mvn spring-boot:run
# Build
mvn clean package
```

### Frontend (Vue 3)
```bash
cd frontend
# Development server (port 5173)
npm run dev
# Production build
npm run build
# Type check only
vue-tsc -b
```

### Database
- Initialize with `backend/src/main/resources/sql/init.sql`
- Connection: `jdbc:mysql://localhost:3306/create_and_magic`

## Architecture

### Backend Structure
```
backend/src/main/java/com/createmagic/cointracker/
├── CoinTrackerApplication.java     # Main entry, @MapperScan here
├── config/                         # Configuration classes
│   ├── AiConfig.java              # Spring AI ChatClient bean
│   ├── SaTokenConfig.java         # SA-Token auth config
│   ├── MyMetaObjectHandler.java   # Auto-fill timestamps
│   └── GlobalExceptionHandler.java
├── controller/                     # REST endpoints
├── service/                        # Business logic
├── mapper/                         # MyBatis-Plus mappers
├── entity/                         # Database entities (Lombok)
├── dto/                            # Data transfer objects
```

### Frontend Structure
```
frontend/src/
├── main.ts                        # App entry
├── App.vue                        # Root component
├── router/index.ts                # Vue Router with auth guard
├── utils/request.ts               # Axios instance with interceptors
└── views/                         # Page components
    ├── Login.vue                  # Auth page
    ├── Home.vue                   # Dashboard
    ├── Record.vue                 # Add coin record
    ├── History.vue                # Coin history
    ├── Goal.vue                   # Game goals with AI prediction
    ├── Legendary.vue              # Legendary quests
    ├── PetHeart.vue               # Pet heart records with AI parsing
    ├── Character.vue              # Game character CRUD
    ├── FurnaceCategory.vue        # Furnace categories
    ├── FurnaceRecord.vue          # Furnace smelting records
    ├── FishingRobot.vue           # Fishing robot records
    └── BaitBallRecipe.vue         # Bait ball recipe management
```

### Key Patterns

**Backend**:
- All controllers return wrapped responses; use `StpUtil.getLoginIdAsLong()` to get current user ID
- Entities use Lombok + MyBatis-Plus with logical delete (`deleted` field)
- DTOs are plain classes for API serialization
- AI integration via Spring AI ChatClient (configured for local Ollama with qwen3:1.7b)

**Frontend**:
- Route auth via `localStorage.getItem('token')` check in router guard
- Token sent as `satoken` header via axios interceptor
- 401 responses trigger redirect to `/login`
- UI library: Naive UI components
- Charts: ECharts
- Markdown rendering: marked

### API Endpoints (Backend Context)
All API routes are under `/api` prefix (configured in frontend `request.ts`).

### AI Features
- AI is configured to use a local Ollama instance (`http://localhost:11434`) with `qwen3:1.7b` model
- The ChatClient system prompt identifies it as a "创造与魔法" game assistant
- AI features include: parsing natural language for pet heart records, game goal predictions

### Database Migration
For existing databases, run `backend/src/main/resources/sql/migration_add_character.sql` to:
- Create `game_character` table
- Add `character_id` to `pet_heart` and `legendary_quest`
- Remove `character_name` column from both tables
- Migrate existing character names to `game_character` via `account_remark` mapping

### New Module: GameCharacter
- Entity: `GameCharacter.java` (user_id + name + account_remark)
- API: `/api/character/list|create|update|delete/{id}`
- Frontend: `/character` page for managing game characters
- Both `PetHeart` and `LegendaryQuest` now reference `character_id` (not character name string)
