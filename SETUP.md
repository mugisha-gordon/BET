# Setup Guide

## Prerequisites

- Node.js 18+ installed
- Docker & Docker Compose installed
- npm or yarn package manager

## Step 1: Install Dependencies

```bash
# Install root dependencies
npm install

# Install server dependencies
cd server
npm install

# Install app dependencies
cd ../app
npm install

# Install admin dependencies (if separate)
cd ../admin
npm install
```

## Step 2: Start Docker Services

```bash
# From root directory
docker-compose up -d
```

This will start:
- PostgreSQL on port 5432
- Redis on port 6379

## Step 3: Configure Environment Variables

### Server (.env)

Create `server/.env` file:

```env
DATABASE_URL="postgresql://betuser:betpass123@localhost:5432/betdb?schema=public"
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

### App (.env.local)

Create `app/.env.local` file:

```env
NEXT_PUBLIC_API_URL=http://localhost:3001/api
```

## Step 4: Database Setup

```bash
cd server

# Generate Prisma Client
npm run prisma:generate

# Run migrations
npm run prisma:migrate

# Seed database
npm run prisma:seed
```

## Step 5: Start Development Servers

### Option 1: Run all from root

```bash
# From root directory
npm run dev
```

### Option 2: Run separately

```bash
# Terminal 1 - Backend
cd server
npm run start:dev

# Terminal 2 - Frontend
cd app
npm run dev

# Terminal 3 - Admin (if separate)
cd admin
npm run dev
```

## Step 6: Access the Application

- **Frontend**: http://localhost:3000
- **Backend API**: http://localhost:3001/api
- **Admin Dashboard**: http://localhost:3002 (if separate)

## Default Login Credentials

After seeding:

**Admin:**
- Email: `admin@bet.com`
- Password: `admin123`

**User:**
- Email: `user@bet.com`
- Password: `user123`
- Wallet Balance: 10,000

## Troubleshooting

### Database Connection Issues

```bash
# Check if PostgreSQL is running
docker ps

# Restart Docker services
docker-compose restart
```

### Port Already in Use

Change ports in:
- `server/.env` (PORT)
- `app/package.json` (dev script)
- `docker-compose.yml` (if needed)

### Prisma Issues

```bash
cd server
npx prisma generate
npx prisma migrate reset
npm run prisma:seed
```

## Production Deployment

1. Update environment variables for production
2. Build all applications:
   ```bash
   npm run build
   ```
3. Use process manager (PM2) for Node.js apps
4. Configure reverse proxy (Nginx)
5. Set up SSL certificates
6. Configure database backups

