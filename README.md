# Sports Betting Platform

A complete production-grade sports betting platform with real sports, virtual sports, and comprehensive betting logic.

## Features

- 🏆 **Real Sports Betting**: Integration with TheSportsDB API
- 🎮 **Virtual Sports**: AI-generated matches with live simulation
- 💰 **Wallet System**: Deposit, withdraw, and transaction management
- 📊 **Admin Dashboard**: Complete management interface
- 🔐 **Authentication**: JWT-based user and admin authentication
- ⚡ **Real-time Updates**: WebSocket for live virtual matches
- 📱 **Mobile-First**: Responsive design for all devices

## Tech Stack

### Frontend
- Next.js 14 (App Router)
- React 18
- TypeScript
- TailwindCSS
- ShadCN UI

### Backend
- NestJS
- TypeScript
- PostgreSQL
- Prisma ORM
- Redis
- Socket.io

## Getting Started

### Prerequisites
- Node.js 18+
- Docker & Docker Compose
- npm or yarn

### Installation

1. Clone the repository
```bash
git clone <repository-url>
cd BET
```

2. Install dependencies
```bash
npm install
cd app && npm install
cd ../server && npm install
cd ../admin && npm install
```

3. Start Docker services
```bash
docker-compose up -d
```

4. Set up environment variables
```bash
# Copy example env files
cp server/.env.example server/.env
cp app/.env.example app/.env
cp admin/.env.example admin/.env
```

5. Run database migrations
```bash
npm run db:migrate
npm run db:seed
```

6. Start development servers
```bash
npm run dev
```

### Access Points

- **Frontend**: http://localhost:3000
- **Backend API**: http://localhost:3001
- **Admin Dashboard**: http://localhost:3002
- **PostgreSQL**: localhost:5432
- **Redis**: localhost:6379

## Project Structure

```
BET/
├── app/              # Next.js frontend
├── server/           # NestJS backend
├── admin/            # Next.js admin dashboard
├── prisma/           # Database schema
├── docker-compose.yml
└── package.json
```

## Documentation

- [System Architecture](./ARCHITECTURE.md)
- [Database ERD](./ERD.md)
- [API Routes](./API_ROUTES.md)
- [Component Tree](./COMPONENT_TREE.md)
- [Project Roadmap](./PROJECT_ROADMAP.md)

## Development

### Backend
```bash
cd server
npm run start:dev
```

### Frontend
```bash
cd app
npm run dev
```

### Admin
```bash
cd admin
npm run dev
```

## License

MIT

