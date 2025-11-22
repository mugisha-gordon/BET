# Sports Betting Platform - System Architecture

## 1. System Overview

### Technology Stack

**Frontend:**
- Next.js 14 (App Router)
- React 18
- TypeScript
- TailwindCSS
- ShadCN UI Components
- WebSocket Client (Socket.io)

**Backend:**
- NestJS (Node.js Framework)
- TypeScript
- PostgreSQL (Primary Database)
- Prisma ORM
- Redis (Caching & Live Odds)
- Socket.io (WebSocket Server)
- JWT Authentication

**Infrastructure:**
- Docker & Docker Compose
- Nginx (Reverse Proxy - optional)

### Architecture Pattern
- **Monorepo Structure**: Separate apps for frontend, backend, and admin
- **RESTful API**: Standard HTTP endpoints
- **WebSocket**: Real-time updates for virtual sports
- **Microservices-ready**: Modular backend services

---

## 2. System Components

### 2.1 Frontend Application (`/app`)
- Public pages (Home, Sports, Virtuals)
- User authentication (Login/Register)
- Betting interface (Bet slip, Multi-bet)
- Wallet management (Deposit/Withdraw)
- User dashboard (Bet history, Transactions)

### 2.2 Backend API (`/server`)
- Authentication Service (JWT)
- Sports Service (Real fixtures from TheSportsDB)
- Betting Service (Place bets, Calculate odds)
- Wallet Service (Deposit/Withdraw logic)
- Virtual Sports Engine (Match simulation, RNG)
- Admin Service (CRUD operations)

### 2.3 Admin Dashboard (`/admin`)
- Event management
- Odds configuration
- User management
- Withdrawal approvals
- Match result input
- Analytics dashboard

---

## 3. Data Flow

### 3.1 Real Sports Betting Flow
```
TheSportsDB API → Backend Cron Job → PostgreSQL → Frontend Display
User Places Bet → Backend Validation → Wallet Deduction → Bet Record
Match Result → Admin Input → Auto Settlement → Wallet Credit
```

### 3.2 Virtual Sports Flow
```
Virtual Engine → Generate Fixtures → Calculate Odds → WebSocket Broadcast
User Places Bet → Validation → Wallet Deduction → Bet Record
Match Simulation → RNG Result → WebSocket Update → Auto Settlement
```

### 3.3 Wallet Flow
```
Deposit Request → Admin Approval → Wallet Credit → Transaction Log
Withdraw Request → Admin Approval → Wallet Debit → Transaction Log
```

---

## 4. Security Architecture

- **JWT Tokens**: Stateless authentication
- **Rate Limiting**: Prevent abuse
- **Input Validation**: Zod schemas
- **SQL Injection Prevention**: Prisma ORM
- **XSS Prevention**: Input sanitization
- **CORS**: Configured for frontend domains
- **Environment Variables**: Sensitive data protection

---

## 5. Scalability Considerations

- **Redis Caching**: Fast odds retrieval
- **Database Indexing**: Optimized queries
- **WebSocket Connection Pooling**: Efficient real-time updates
- **Background Jobs**: Cron for fixture updates
- **Horizontal Scaling**: Stateless API design

---

## 6. Deployment Architecture

```
┌─────────────┐
│   Nginx     │ (Reverse Proxy)
└──────┬──────┘
       │
   ┌───┴───┐
   │       │
┌──▼──┐ ┌──▼──┐
│ App │ │Admin│ (Next.js Apps)
└──┬──┘ └──┬──┘
   │       │
   └───┬───┘
       │
   ┌───▼───┐
   │Server │ (NestJS API)
   └───┬───┘
       │
   ┌───┴───┐
   │       │
┌──▼──┐ ┌──▼──┐
│PostgreSQL│ │Redis│
└─────────┘ └─────┘
```

