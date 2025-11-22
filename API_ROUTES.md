# API Routes Map

## Base URL
- Development: `http://localhost:3001/api`
- Production: `https://api.yourdomain.com/api`

---

## Authentication Routes

### POST `/auth/register`
**Description:** User registration
**Body:**
```json
{
  "email": "user@example.com",
  "password": "password123",
  "firstName": "John",
  "lastName": "Doe",
  "phone": "+1234567890"
}
```
**Response:** `{ user, token }`

### POST `/auth/login`
**Description:** User login
**Body:**
```json
{
  "email": "user@example.com",
  "password": "password123"
}
```
**Response:** `{ user, token }`

### POST `/auth/refresh`
**Description:** Refresh JWT token
**Headers:** `Authorization: Bearer <token>`
**Response:** `{ token }`

### GET `/auth/me`
**Description:** Get current user
**Headers:** `Authorization: Bearer <token>`
**Response:** `{ user }`

---

## Sports Routes (Real Sports)

### GET `/sports/fixtures`
**Description:** Get upcoming fixtures
**Query Params:**
- `sport?`: Filter by sport type
- `league?`: Filter by league
- `date?`: Filter by date
- `page?`: Page number
- `limit?`: Items per page

**Response:**
```json
{
  "data": [Event],
  "pagination": { "page", "limit", "total" }
}
```

### GET `/sports/fixtures/:id`
**Description:** Get fixture details with markets
**Response:** `{ event, markets, outcomes }`

### GET `/sports/leagues`
**Description:** Get available leagues
**Response:** `{ leagues: [] }`

### GET `/sports/teams`
**Description:** Get teams by league
**Query Params:** `league`
**Response:** `{ teams: [] }`

---

## Betting Routes

### POST `/bets/place`
**Description:** Place a bet
**Headers:** `Authorization: Bearer <token>`
**Body:**
```json
{
  "selections": [
    {
      "eventId": 1,
      "marketId": 1,
      "outcomeId": 1,
      "odds": 2.5
    }
  ],
  "stake": 100,
  "betType": "SINGLE"
}
```
**Response:** `{ bet, betSlipId }`

### GET `/bets/history`
**Description:** Get user's bet history
**Headers:** `Authorization: Bearer <token>`
**Query Params:**
- `status?`: Filter by status
- `page?`: Page number
- `limit?`: Items per page

**Response:** `{ bets: [], pagination }`

### GET `/bets/:id`
**Description:** Get bet details
**Headers:** `Authorization: Bearer <token>`
**Response:** `{ bet, selections }`

### POST `/bets/cashout`
**Description:** Cash out a bet (partial or full)
**Headers:** `Authorization: Bearer <token>`
**Body:**
```json
{
  "betId": 1,
  "amount": 50
}
```
**Response:** `{ success, cashoutValue }`

### GET `/bets/calculate`
**Description:** Calculate potential winnings
**Body:**
```json
{
  "selections": [...],
  "stake": 100,
  "betType": "ACCUMULATOR"
}
```
**Response:** `{ odds, potentialWin }`

---

## Virtual Sports Routes

### GET `/virtual/events`
**Description:** Get virtual events
**Query Params:**
- `type?`: Filter by type (FOOTBALL, BASKETBALL, etc.)
- `status?`: Filter by status (UPCOMING, LIVE, FINISHED)
- `page?`: Page number

**Response:** `{ events: [], pagination }`

### GET `/virtual/events/:id`
**Description:** Get virtual event details
**Response:** `{ event, markets, outcomes }`

### GET `/virtual/live`
**Description:** Get currently live virtual matches
**Response:** `{ events: [] }`

### GET `/virtual/results`
**Description:** Get finished virtual matches
**Query Params:**
- `type?`: Filter by type
- `date?`: Filter by date
- `page?`: Page number

**Response:** `{ events: [], pagination }`

### POST `/virtual/place-bet`
**Description:** Place bet on virtual event
**Headers:** `Authorization: Bearer <token>`
**Body:** Same as `/bets/place`
**Response:** `{ bet, betSlipId }`

---

## Wallet Routes

### GET `/wallet/balance`
**Description:** Get wallet balance
**Headers:** `Authorization: Bearer <token>`
**Response:** `{ balance, lockedBalance, availableBalance }`

### POST `/wallet/deposit`
**Description:** Request deposit
**Headers:** `Authorization: Bearer <token>`
**Body:**
```json
{
  "amount": 1000,
  "paymentMethod": "BANK_TRANSFER",
  "reference": "TXN123456"
}
```
**Response:** `{ transaction, status }`

### POST `/wallet/withdraw`
**Description:** Request withdrawal
**Headers:** `Authorization: Bearer <token>`
**Body:**
```json
{
  "amount": 500,
  "bankAccount": "1234567890",
  "accountName": "John Doe"
}
```
**Response:** `{ withdrawal, status }`

### GET `/wallet/transactions`
**Description:** Get transaction history
**Headers:** `Authorization: Bearer <token>`
**Query Params:**
- `type?`: Filter by type
- `status?`: Filter by status
- `page?`: Page number

**Response:** `{ transactions: [], pagination }`

---

## Admin Routes

### POST `/admin/auth/login`
**Description:** Admin login
**Body:**
```json
{
  "email": "admin@example.com",
  "password": "password123"
}
```
**Response:** `{ admin, token }`

### GET `/admin/dashboard/stats`
**Description:** Get dashboard statistics
**Headers:** `Authorization: Bearer <admin_token>`
**Response:** `{ totalUsers, totalBets, totalRevenue, pendingWithdrawals }`

### POST `/admin/events`
**Description:** Create/Update event
**Headers:** `Authorization: Bearer <admin_token>`
**Body:** Event data
**Response:** `{ event }`

### POST `/admin/events/:id/result`
**Description:** Update match result
**Headers:** `Authorization: Bearer <admin_token>`
**Body:**
```json
{
  "homeScore": 2,
  "awayScore": 1
}
```
**Response:** `{ event, settledBets }`

### POST `/admin/events/:id/odds`
**Description:** Update odds
**Headers:** `Authorization: Bearer <admin_token>`
**Body:**
```json
{
  "marketId": 1,
  "outcomes": [
    { "outcomeId": 1, "odds": 2.5 },
    { "outcomeId": 2, "odds": 3.0 }
  ]
}
```
**Response:** `{ success }`

### GET `/admin/users`
**Description:** Get all users
**Headers:** `Authorization: Bearer <admin_token>`
**Query Params:** `page`, `limit`, `search?`
**Response:** `{ users: [], pagination }`

### POST `/admin/users/:id/status`
**Description:** Update user status
**Headers:** `Authorization: Bearer <admin_token>`
**Body:** `{ isActive: true/false }`
**Response:** `{ user }`

### GET `/admin/withdrawals`
**Description:** Get withdrawal requests
**Headers:** `Authorization: Bearer <admin_token>`
**Query Params:** `status?`, `page?`
**Response:** `{ withdrawals: [], pagination }`

### POST `/admin/withdrawals/:id/approve`
**Description:** Approve withdrawal
**Headers:** `Authorization: Bearer <admin_token>`
**Body:** `{ approved: true, notes?: "string" }`
**Response:** `{ withdrawal }`

### POST `/admin/withdrawals/:id/reject`
**Description:** Reject withdrawal
**Headers:** `Authorization: Bearer <admin_token>`
**Body:** `{ reason: "string" }`
**Response:** `{ withdrawal }`

### POST `/admin/deposits/:id/approve`
**Description:** Approve deposit
**Headers:** `Authorization: Bearer <admin_token>`
**Response:** `{ transaction }`

### GET `/admin/virtual/events`
**Description:** Get virtual events (admin view)
**Headers:** `Authorization: Bearer <admin_token>`
**Response:** `{ events: [] }`

### POST `/admin/virtual/events/generate`
**Description:** Generate new virtual fixtures
**Headers:** `Authorization: Bearer <admin_token>`
**Body:**
```json
{
  "type": "FOOTBALL",
  "count": 10
}
```
**Response:** `{ events: [] }`

---

## WebSocket Events

### Connection
**Event:** `connection`
**Client sends:** `{ token }`
**Server responds:** `{ connected: true, userId }`

### Virtual Sports Live Updates
**Event:** `virtual:match:update`
**Server sends:**
```json
{
  "eventId": 1,
  "status": "LIVE",
  "homeScore": 1,
  "awayScore": 0,
  "minute": 45,
  "events": ["Goal! Home team scores"]
}
```

**Event:** `virtual:match:finished`
**Server sends:**
```json
{
  "eventId": 1,
  "status": "FINISHED",
  "homeScore": 2,
  "awayScore": 1,
  "result": "HOME_WIN"
}
```

### Bet Updates
**Event:** `bet:status:update`
**Server sends:**
```json
{
  "betId": 1,
  "status": "WON",
  "winning": 250
}
```

---

## Error Responses

All errors follow this format:
```json
{
  "statusCode": 400,
  "message": "Error message",
  "error": "Bad Request"
}
```

**Status Codes:**
- `200`: Success
- `201`: Created
- `400`: Bad Request
- `401`: Unauthorized
- `403`: Forbidden
- `404`: Not Found
- `500`: Internal Server Error

