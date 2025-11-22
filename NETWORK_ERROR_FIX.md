# Network Error - Quick Fix Guide

## 🔍 Common Causes & Solutions

### 1. Backend Server Not Running

**Check:**
```powershell
# Make sure backend is running
cd C:\xampp\htdocs\BET\server
npm run start:dev
```

**You should see:**
```
🚀 Server running on http://localhost:3001
```

### 2. Wrong API URL

**Check `app/.env.local` exists and has:**
```
NEXT_PUBLIC_API_URL=http://localhost:3001/api
```

**If file doesn't exist, create it:**
```powershell
cd C:\xampp\htdocs\BET\app
echo NEXT_PUBLIC_API_URL=http://localhost:3001/api > .env.local
```

### 3. Port Already in Use

**Check if port 3001 is free:**
```powershell
netstat -ano | findstr :3001
```

**If something is using it:**
- Change port in `server/.env`: `PORT=3002`
- Update `app/.env.local`: `NEXT_PUBLIC_API_URL=http://localhost:3002/api`
- Restart both servers

### 4. CORS Error

**Check `server/.env` has:**
```
APP_URL=http://localhost:3000
```

**Or update `server/src/main.ts` CORS to allow all (development only):**
```typescript
app.enableCors({
  origin: true, // Allow all origins in dev
  credentials: true,
});
```

### 5. Database Connection Error

**If backend crashes on startup:**
- Check `server/.env` DATABASE_URL is correct
- Make sure PostgreSQL/SQLite is accessible
- Run: `cd server && npm run prisma:generate`

## ✅ Quick Test

**Test if backend is accessible:**
```powershell
# Open browser or PowerShell
curl http://localhost:3001/api
```

**Or test in browser:**
- Go to: http://localhost:3001/api
- Should see: `{"statusCode":404,"message":"Cannot GET /api","error":"Not Found"}` (this is OK - means server is running)

## 🔧 Step-by-Step Fix

1. **Stop all servers** (Ctrl+C in terminals)

2. **Start Backend:**
   ```powershell
   cd C:\xampp\htdocs\BET\server
   npm run start:dev
   ```
   Wait until you see: `🚀 Server running on http://localhost:3001`

3. **Start Frontend (new terminal):**
   ```powershell
   cd C:\xampp\htdocs\BET\app
   npm run dev
   ```

4. **Test Registration:**
   - Go to: http://localhost:3000/register
   - Try registering

5. **Check Browser Console (F12):**
   - Look for error messages
   - Check Network tab for failed requests

## 🐛 Still Not Working?

**Check these:**
- ✅ Backend terminal shows no errors
- ✅ Frontend terminal shows no errors  
- ✅ `app/.env.local` file exists
- ✅ `server/.env` file exists
- ✅ Ports 3000 and 3001 are free
- ✅ No firewall blocking connections

