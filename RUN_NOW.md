# 🚀 RUN THE WEBSITE NOW - 3 Simple Steps

## Step 1: Install Dependencies (First Time Only)

```powershell
# In PowerShell, run these commands:
cd C:\xampp\htdocs\BET\server
npm install

cd ..\app
npm install
```

## Step 2: Setup Database (Choose One)

### Option A: SQLite (EASIEST - No PostgreSQL needed)

1. Edit `server/prisma/schema.prisma` - Change line 7-8 to:
   ```prisma
   provider = "sqlite"
   url      = "file:./dev.db"
   ```

2. Create `server/.env` file:
   ```
   DATABASE_URL="file:./dev.db"
   JWT_SECRET=secret123
   PORT=3001
   NODE_ENV=development
   SPORTS_API_KEY=1
   SPORTS_API_URL=https://www.thesportsdb.com/api/v1/json
   ```

3. Run:
   ```powershell
   cd server
   npm run prisma:generate
   npm run prisma:migrate
   npm run prisma:seed
   ```

### Option B: PostgreSQL (If you have it installed)

1. Create database `betdb` in PostgreSQL

2. Create `server/.env`:
   ```
   DATABASE_URL="postgresql://postgres:YOUR_PASSWORD@localhost:5432/betdb?schema=public"
   JWT_SECRET=secret123
   PORT=3001
   NODE_ENV=development
   SPORTS_API_KEY=1
   SPORTS_API_URL=https://www.thesportsdb.com/api/v1/json
   ```

3. Run:
   ```powershell
   cd server
   npm run prisma:generate
   npm run prisma:migrate
   npm run prisma:seed
   ```

## Step 3: Create Frontend Config

Create file `app/.env.local`:
```
NEXT_PUBLIC_API_URL=http://localhost:3001/api
```

## Step 4: Start Servers

### Easiest Way: Double-click `START.bat`

Or manually open 2 terminals:

**Terminal 1 (Backend):**
```powershell
cd C:\xampp\htdocs\BET\server
npm run start:dev
```

**Terminal 2 (Frontend):**
```powershell
cd C:\xampp\htdocs\BET\app
npm run dev
```

## ✅ Open Your Browser

Go to: **http://localhost:3000**

**Login with:**
- Email: `user@bet.com`
- Password: `user123`

---

## 🎯 That's It!

The website is now running locally on your PC.

**Quick Tips:**
- Backend runs on port 3001
- Frontend runs on port 3000
- Use SQLite if you don't want to install PostgreSQL
- Redis is optional (app works without it)

