# Database Entity Relationship Diagram

## ERD (Mermaid)

```mermaid
erDiagram
    User ||--o{ Wallet : has
    User ||--o{ Bet : places
    User ||--o{ Transaction : makes
    User ||--o{ Withdrawal : requests
    
    Wallet ||--o{ Transaction : contains
    
    Bet ||--o{ BetSelection : contains
    Bet }o--|| User : belongs_to
    
    BetSelection }o--|| Market : references
    BetSelection }o--|| Outcome : references
    BetSelection }o--|| Event : references
    BetSelection }o--|| VirtualEvent : references
    
    Event ||--o{ Market : has
    Market ||--o{ Outcome : has
    
    VirtualEvent ||--o{ VirtualMarket : has
    VirtualMarket ||--o{ VirtualOutcome : has
    
    Admin ||--o{ Event : manages
    Admin ||--o{ VirtualEvent : manages
    Admin ||--o{ Withdrawal : approves
    
    User {
        int id PK
        string email UK
        string password_hash
        string first_name
        string last_name
        string phone
        enum role
        boolean is_active
        datetime created_at
        datetime updated_at
    }
    
    Wallet {
        int id PK
        int user_id FK
        decimal balance
        decimal locked_balance
        datetime created_at
        datetime updated_at
    }
    
    Transaction {
        int id PK
        int wallet_id FK
        int user_id FK
        enum type
        enum status
        decimal amount
        string reference
        string description
        json metadata
        datetime created_at
    }
    
    Bet {
        int id PK
        int user_id FK
        string bet_slip_id UK
        enum bet_type
        enum status
        decimal stake
        decimal potential_win
        decimal odds
        boolean is_cashout_available
        decimal cashout_value
        datetime placed_at
        datetime settled_at
    }
    
    BetSelection {
        int id PK
        int bet_id FK
        int event_id FK
        int virtual_event_id FK
        int market_id FK
        int outcome_id FK
        enum selection_type
        decimal odds
        enum status
        datetime created_at
    }
    
    Event {
        int id PK
        string external_id UK
        string sport_type
        string league_name
        string home_team
        string away_team
        datetime match_date
        enum status
        int home_score
        int away_score
        json metadata
        datetime created_at
        datetime updated_at
    }
    
    Market {
        int id PK
        int event_id FK
        string market_type
        string name
        boolean is_active
        datetime created_at
    }
    
    Outcome {
        int id PK
        int market_id FK
        string name
        decimal odds
        boolean is_active
        enum result
        datetime created_at
        datetime updated_at
    }
    
    VirtualEvent {
        int id PK
        string event_type
        string league_name
        string home_team
        string away_team
        datetime scheduled_at
        datetime started_at
        datetime finished_at
        enum status
        int home_score
        int away_score
        json goal_timeline
        string seed
        decimal home_odds
        decimal draw_odds
        decimal away_odds
        datetime created_at
    }
    
    VirtualMarket {
        int id PK
        int virtual_event_id FK
        string market_type
        string name
        boolean is_active
        datetime created_at
    }
    
    VirtualOutcome {
        int id PK
        int virtual_market_id FK
        string name
        decimal odds
        boolean is_active
        enum result
        datetime created_at
    }
    
    Withdrawal {
        int id PK
        int user_id FK
        decimal amount
        enum status
        string bank_account
        string account_name
        string admin_notes
        int approved_by FK
        datetime requested_at
        datetime approved_at
    }
    
    Admin {
        int id PK
        string email UK
        string password_hash
        string name
        enum role
        boolean is_active
        datetime created_at
    }
```

## Entity Descriptions

### User
- Core user account information
- Role: USER, ADMIN
- Links to wallet, bets, transactions

### Wallet
- User's balance and locked funds (for pending bets)
- One-to-one with User

### Transaction
- All financial movements (deposit, withdraw, bet, win)
- Type: DEPOSIT, WITHDRAW, BET, WIN, REFUND
- Status: PENDING, COMPLETED, FAILED, CANCELLED

### Bet
- Main bet record
- Bet types: SINGLE, DOUBLE, TREBLE, ACCUMULATOR
- Status: PENDING, WON, LOST, CASHED_OUT, VOID

### BetSelection
- Individual selections within a bet
- Can reference real Event or VirtualEvent
- Links to Market and Outcome

### Event (Real Sports)
- Real sports fixtures from TheSportsDB
- Stores match details and scores
- External ID for API sync

### Market
- Betting markets (1X2, Over/Under, etc.)
- Belongs to an Event

### Outcome
- Specific betting outcome (Home Win, Over 2.5, etc.)
- Contains odds and result status

### VirtualEvent
- Simulated sports matches
- Contains RNG seed for fairness
- Goal timeline for live updates

### VirtualMarket & VirtualOutcome
- Same structure as real sports markets
- For virtual betting options

### Withdrawal
- User withdrawal requests
- Requires admin approval
- Tracks approval workflow

### Admin
- Admin user accounts
- Separate from regular users

