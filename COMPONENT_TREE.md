# Frontend Component Tree

## App Structure (Next.js 14 App Router)

```
/app
├── layout.tsx (Root layout)
├── page.tsx (Homepage)
├── (auth)/
│   ├── login/
│   │   └── page.tsx
│   └── register/
│       └── page.tsx
├── (sports)/
│   ├── sports/
│   │   ├── page.tsx (Sports listing)
│   │   └── [id]/
│   │       └── page.tsx (Event details)
│   └── my-bets/
│       └── page.tsx
├── (virtual)/
│   ├── virtual/
│   │   ├── page.tsx (Virtual sports hub)
│   │   ├── football/
│   │   │   └── page.tsx
│   │   ├── basketball/
│   │   │   └── page.tsx
│   │   └── [id]/
│   │       └── page.tsx (Live virtual match)
│   └── results/
│       └── page.tsx
├── (wallet)/
│   ├── wallet/
│   │   ├── page.tsx (Wallet overview)
│   │   ├── deposit/
│   │   │   └── page.tsx
│   │   ├── withdraw/
│   │   │   └── page.tsx
│   │   └── transactions/
│   │       └── page.tsx
└── (admin)/
    └── admin/
        ├── layout.tsx (Admin layout)
        ├── page.tsx (Dashboard)
        ├── events/
        │   ├── page.tsx
        │   └── [id]/
        │       └── page.tsx
        ├── users/
        │   └── page.tsx
        ├── withdrawals/
        │   └── page.tsx
        └── virtual/
            └── page.tsx
```

## Component Library Structure

```
/components
├── ui/ (ShadCN components)
│   ├── button.tsx
│   ├── card.tsx
│   ├── input.tsx
│   ├── select.tsx
│   ├── dialog.tsx
│   ├── table.tsx
│   └── ...
├── layout/
│   ├── Header.tsx
│   ├── Footer.tsx
│   ├── Sidebar.tsx
│   └── MobileNav.tsx
├── auth/
│   ├── LoginForm.tsx
│   ├── RegisterForm.tsx
│   └── AuthGuard.tsx
├── sports/
│   ├── SportsList.tsx
│   ├── EventCard.tsx
│   ├── EventDetails.tsx
│   ├── MarketSelector.tsx
│   ├── OddsButton.tsx
│   └── FixtureList.tsx
├── betting/
│   ├── BetSlip.tsx
│   ├── BetSlipItem.tsx
│   ├── BetCalculator.tsx
│   ├── CashoutButton.tsx
│   └── BetHistory.tsx
├── virtual/
│   ├── VirtualMatchCard.tsx
│   ├── LiveVirtualMatch.tsx
│   ├── VirtualScoreboard.tsx
│   ├── VirtualTimeline.tsx
│   ├── VirtualFixtures.tsx
│   └── VirtualResults.tsx
├── wallet/
│   ├── WalletBalance.tsx
│   ├── DepositForm.tsx
│   ├── WithdrawForm.tsx
│   ├── TransactionList.tsx
│   └── TransactionCard.tsx
├── admin/
│   ├── AdminDashboard.tsx
│   ├── EventManager.tsx
│   ├── OddsEditor.tsx
│   ├── UserManager.tsx
│   ├── WithdrawalApproval.tsx
│   └── ResultInput.tsx
└── shared/
    ├── LoadingSpinner.tsx
    ├── ErrorMessage.tsx
    ├── EmptyState.tsx
    ├── Pagination.tsx
    └── NotificationToast.tsx
```

## Component Details

### Layout Components

**Header.tsx**
- Logo
- Navigation menu
- User menu (balance, profile)
- Bet slip toggle
- Mobile menu button

**Footer.tsx**
- Links (Terms, Privacy, Support)
- Social media
- Copyright

**Sidebar.tsx** (Admin)
- Admin navigation
- Quick stats
- Logout

### Sports Components

**SportsList.tsx**
- Filter by sport/league
- Search functionality
- Event cards grid/list view

**EventCard.tsx**
- Team names
- Match date/time
- Quick odds preview
- "View Details" button

**EventDetails.tsx**
- Full match information
- All available markets
- Odds display
- "Add to Bet Slip" buttons

**MarketSelector.tsx**
- Market tabs (1X2, Over/Under, etc.)
- Outcome buttons with odds

**OddsButton.tsx**
- Outcome name
- Odds value
- Click to add to bet slip
- Visual feedback

### Betting Components

**BetSlip.tsx**
- Sticky sidebar/modal
- List of selections
- Stake input
- Bet type selector
- Potential win display
- Place bet button
- Cashout options

**BetSlipItem.tsx**
- Selection details
- Remove button
- Odds display

**BetCalculator.tsx**
- Real-time calculation
- Shows odds multiplication
- Displays potential win

**CashoutButton.tsx**
- Current cashout value
- Partial/Full options
- Confirm cashout

**BetHistory.tsx**
- Filter by status
- Bet cards with details
- Status badges
- Win/loss indicators

### Virtual Components

**VirtualMatchCard.tsx**
- Match preview
- Scheduled time
- Odds preview
- Status badge

**LiveVirtualMatch.tsx**
- Real-time scoreboard
- Match clock
- Goal timeline
- Live updates via WebSocket
- Current odds

**VirtualScoreboard.tsx**
- Team names
- Current score
- Match time
- Status indicator

**VirtualTimeline.tsx**
- Event timeline
- Goals, cards, etc.
- Animated updates

**VirtualFixtures.tsx**
- Upcoming matches
- Countdown timers
- Quick bet buttons

**VirtualResults.tsx**
- Finished matches
- Results archive
- Filter by date/type

### Wallet Components

**WalletBalance.tsx**
- Total balance
- Available balance
- Locked balance
- Quick actions

**DepositForm.tsx**
- Amount input
- Payment method selector
- Reference input
- Submit button

**WithdrawForm.tsx**
- Amount input
- Bank account details
- Validation
- Submit button

**TransactionList.tsx**
- Filterable list
- Transaction cards
- Status badges
- Date sorting

### Admin Components

**AdminDashboard.tsx**
- Stats cards (users, bets, revenue)
- Charts (revenue, bets over time)
- Recent activity
- Quick actions

**EventManager.tsx**
- Event list/table
- Create/Edit forms
- Delete actions
- Bulk operations

**OddsEditor.tsx**
- Market selection
- Odds input fields
- Save button
- Validation

**UserManager.tsx**
- User table
- Search/filter
- Status toggle
- View details

**WithdrawalApproval.tsx**
- Pending withdrawals list
- User details
- Approve/Reject buttons
- Notes field

**ResultInput.tsx**
- Match selection
- Score inputs
- Submit button
- Auto-settle toggle

### Shared Components

**LoadingSpinner.tsx**
- Animated spinner
- Size variants

**ErrorMessage.tsx**
- Error display
- Retry button

**EmptyState.tsx**
- Icon
- Message
- Action button

**Pagination.tsx**
- Page numbers
- Next/Prev buttons
- Page size selector

**NotificationToast.tsx**
- Toast notifications
- Success/Error/Info variants
- Auto-dismiss

## State Management

- **React Context**: Auth, Wallet, Bet Slip
- **React Query**: API data fetching/caching
- **Zustand** (optional): Global state
- **WebSocket Hook**: Real-time updates

## Styling

- **TailwindCSS**: Utility classes
- **ShadCN UI**: Pre-built components
- **CSS Modules**: Component-specific styles
- **Responsive Design**: Mobile-first approach

