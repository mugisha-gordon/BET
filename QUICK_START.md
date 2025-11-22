# Quick Start Guide - Run Locally (No Docker)

## 🚀 Fastest Way to Run (5 Steps)

### Step 1: Install PostgreSQL (if not installed)

**Option A: Download PostgreSQL**
- Download from: https://www.postgresql.org/download/windows/
- Install with default settings
- Remember the password you set (we'll use `postgres` as default)

**Option B: Use XAMPP MySQL (Alternative - requires schema changes)**
- Skip if you want to use PostgreSQL

### Step 2: Install Node Dependencies

```powershell
# Install server dependencies
cd server
npm install

# Install app dependencies  
cd ../app
npm install
```

### Step 3: Create Environment Files

**Create `server/.env`:**
```env
DATABASE_URL="postgresql://postgres:postgres@localhost:5432/betdb?schema=public"
JWT_SECRET=your-super-secret-jwt-key-change-in-production
JWT_EXPIRES_IN=7d
REDIS_HOST=localhost
REDIS_PORT=6379
PORT=3001
NODE_ENV=development
SPORTS_API_KEY=1
SPORTS_API_URL=https://www.thesportsdb.com/api/v1/json
APP_URL=http://localhost:3000
ADMIN_URL=http://localhost:3002
```

**Create `app/.env.local`:**
```env
NEXT_PUBLIC_API_URL=http://localhost:3001/api
```

**Note:** If you don't have Redis, the app will still work (just without caching).

### Step 4: Setup Database

```powershell
cd server

# Create database (run in PostgreSQL or pgAdmin)
# CREATE DATABASE betdb;

# Generate Prisma Client
npm run prisma:generate

# Run migrations
npm run prisma:migrate

# Seed database
npm run prisma:seed
```

### Step 5: Start Servers

**Open 2 PowerShell terminals:**

**Terminal 1 - Backend:**
```powershell
cd C:\xampp\htdocs\BET\server
npm run start:dev
```

**Terminal 2 - Frontend:**
```powershell
cd C:\xampp\htdocs\BET\app
npm run dev
```

## ✅ Access the Website

- **Frontend**: http://localhost:3000
- **Backend API**: http://localhost:3001/api

## 🔑 Login Credentials

After seeding:
- **User**: `user@bet.com` / `user123`
- **Admin**: `admin@bet.com` / `admin123`

## ⚠️ If PostgreSQL Not Installed

**Simplest Alternative - Use SQLite:**

1. Change `server/prisma/schema.prisma`:
   ```prisma
   datasource db {
     provider = "sqlite"
     url      = "file:./dev.db"
   }
   ```

2. Update `server/.env`:
   ```env
   DATABASE_URL="file:./dev.db"
   ```

3. Then run migrations:
   ```powershell
   cd server
   npm run prisma:generate
   npm run prisma:migrate
   npm run prisma:seed
   ```

## 🐛 Troubleshooting

**Port already in use?**
- Change port in `server/.env` (PORT=3002)
- Or kill process: `netstat -ano | findstr :3001`

**Database connection error?**
- Check PostgreSQL is running
- Verify DATABASE_URL in `server/.env`
- Check username/password

**Module not found?**
- Delete `node_modules` and `package-lock.json`
- Run `npm install` again

