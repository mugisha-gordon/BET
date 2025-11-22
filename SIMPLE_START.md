# 🚀 SIMPLEST WAY TO RUN - 3 Steps

## ⚡ Fastest Method (No Docker Needed)

### Step 1: Install Dependencies (One Time)

Open PowerShell in the BET folder and run:

```powershell
# Install backend dependencies
cd server
npm install

# Install frontend dependencies
cd ../app
npm install
```

### Step 2: Setup Database

**If you have PostgreSQL:**
1. Create database `betdb` in PostgreSQL
2. Create `server/.env` file with:
   ```
   DATABASE_URL="postgresql://postgres:YOUR_PASSWORD@localhost:5432/betdb?schema=public"
   JWT_SECRET=secret123
   PORT=3001
   NODE_ENV=development
   SPORTS_API_KEY=1
   SPORTS_API_URL=https://www.thesportsdb.com/api/v1/json
   ```

3. Run setup:
   ```powershell
   cd server
   npm run prisma:generate
   npm run prisma:migrate
   npm run prisma:seed
   ```

**If you DON'T have PostgreSQL - Use SQLite (Easier):**

1. Edit `server/prisma/schema.prisma` - change line 7 to:
   ```prisma
   provider = "sqlite"
   url      = "file:./dev.db"
   ```

2. Create `server/.env`:
   ```
   DATABASE_URL="file:./dev.db"
   JWT_SECRET=secret123
   PORT=3001
   NODE_ENV=development
   SPORTS_API_KEY=1
   SPORTS_API_URL=https://www.thesportsdb.com/api/v1/json
   ```

3. Run setup:
   ```powershell
   cd server
   npm run prisma:generate
   npm run prisma:migrate
   npm run prisma:seed
   ```

### Step 3: Create Frontend Config

Create `app/.env.local`:
```
NEXT_PUBLIC_API_URL=http://localhost:3001/api
```

### Step 4: Start Everything

**Option A: Use the batch file (Easiest)**
```powershell
# Just double-click START.bat or run:
.\START.bat
```

**Option B: Manual (2 terminals)**

**Terminal 1:**
```powershell
cd server
npm run start:dev
```

**Terminal 2:**
```powershell
cd app
npm run dev
```

## ✅ Done!

- **Website**: http://localhost:3000
- **API**: http://localhost:3001/api

**Login:**
- Email: `user@bet.com`
- Password: `user123`

---

## 🆘 Quick Fixes

**"Cannot find module" error?**
```powershell
cd server
rm -r node_modules
npm install
```

**"Port 3001 already in use"?**
- Change PORT in `server/.env` to 3002
- Update `app/.env.local` to match

**Database error?**
- Make sure PostgreSQL is running (if using PostgreSQL)
- Or switch to SQLite (easier, no setup needed)

