# BetWin - Revolutionary No-Loss Betting Platform 🎯

A comprehensive Flutter betting application featuring a unique "no-loss" mechanic where users never lose their credits - they either win or keep their bet amount!

## ✨ Key Features

### 🎲 Betting Workflow
- **No-Loss Mechanic**: Credits are never deducted on loss - users keep their bet amount
- Place bets on teams with dynamic odds
- Real-time bet tracking (Active Bets & History)
- Quick bet amounts with intuitive UI
- Animated betting experience with visual feedback
- Win animations and achievement celebrations

### 🎨 Modern UI/UX
- Beautiful onboarding walkthrough explaining the "win but never lose" system
- Clean, modern design with dark mode support
- Smooth animations and transitions
- Gradient containers and custom widgets
- Intuitive bottom navigation
- Responsive and adaptive layouts

### 🔐 Authentication
- Email/Password authentication with Firebase
- Secure sign-up with validation
- Password reset functionality
- Persistent authentication state
- 1000 credits sign-up bonus

### 🏆 Features

#### Home
- Credits dashboard with gradient design
- Featured live events carousel
- Upcoming matches list
- Quick access to betting

#### Teams
- Browse all teams with search functionality
- Follow/Unfollow teams
- Team statistics (followers, win rate)
- Top teams leaderboard
- Category-based filtering

#### Live Streams
- Live events with real-time viewer count
- Upcoming and completed events
- Event details with betting options
- Share events functionality

#### Profile
- User statistics dashboard (Credits, Bets, Win Rate)
- Edit profile
- Achievements & Badges system
- Theme toggle (Dark/Light mode)
- Wallet management
- Settings and preferences

### 🎖️ Achievements System
- Multiple achievement types:
  - First Bet
  - First Win
  - Big Winner (10 wins)
  - Loyal Fan (Follow 5 teams)
  - Social Butterfly (50 messages)
  - Streak Master (5 wins in a row)
  - Early Bird (Bet on upcoming events)
  - Live Enthusiast (Watch 10 live events)
- Credit rewards for unlocking achievements
- Visual progress indicators

### 💬 Real-Time Chat
- Live event chat using Firestore
- Real-time message updates
- User avatars and timestamps
- Message bubbles with proper formatting
- Smooth scrolling and animations

### 🔔 Push Notifications
- Firebase Cloud Messaging (FCM) integration
- Notifications for:
  - Live events starting
  - Bet results
  - Team updates
  - Achievement unlocks
- Topic-based subscriptions
- Background and foreground message handling

## 🏗️ Architecture

### Clean Architecture
```
lib/
├── config/                 # Configuration & DI
│   └── dependency_injection.dart
├── core/                   # Core utilities
│   ├── constants/         # App constants, colors, strings
│   ├── theme/             # Theme configuration
│   ├── utils/             # Utility functions
│   ├── routes/            # App routing
│   └── widgets/           # Reusable widgets
├── data/                   # Data layer
│   ├── models/            # Data models (Firestore)
│   ├── repositories/      # Repository implementations
│   └── datasources/       # Remote/Local data sources
├── domain/                 # Domain layer
│   ├── entities/          # Business entities
│   ├── repositories/      # Repository interfaces
│   └── usecases/          # Business logic
└── presentation/          # Presentation layer
    ├── auth/              # Authentication screens
    ├── betting/           # Betting screens
    ├── home/              # Home & navigation
    ├── onboarding/        # Onboarding flow
    ├── profile/           # Profile & settings
    ├── streams/           # Live streams
    └── teams/             # Teams management
```

### State Management
- **BLoC Pattern** for complex state management
- **Cubit** for simple state (theme)
- **GetX** for dependency injection
- Stream-based reactive programming

### Backend Integration

#### Firebase Services
- **Firebase Authentication**: Email/password auth
- **Cloud Firestore**: Real-time database for:
  - Users
  - Teams
  - Events
  - Bets
  - Chats
  - Achievements
- **Firebase Storage**: Profile images, team logos, event thumbnails
- **Firebase Cloud Messaging**: Push notifications

#### Collections Structure
```
users/
├── {userId}/
    ├── email, displayName, photoUrl
    ├── credits, totalEarnings, totalBets, totalWins
    ├── followingTeams[]
    └── unlockedAchievements[]

teams/
├── {teamId}/
    ├── name, description, logoUrl, category
    ├── followers, totalWins, totalMatches, winRate
    └── isActive

events/
├── {eventId}/
    ├── title, description, thumbnailUrl
    ├── homeTeamId, awayTeamId
    ├── status (upcoming, live, completed)
    ├── scores, winnerTeamId
    └── viewersCount, odds

bets/
├── {betId}/
    ├── userId, eventId, teamId
    ├── amount, odds, potentialWin
    ├── status (active, won, lost, refunded)
    └── timestamps

chats/
├── {chatId}/
    └── messages/
        ├── {messageId}/
            ├── senderId, senderName, content
            └── timestamp
```

## 🚀 Getting Started

### Prerequisites
- Flutter SDK (3.10.0 or higher)
- Firebase account
- Android Studio / VS Code
- Git

### Installation

1. **Clone the repository**
```bash
git clone <repository-url>
cd sales_bet_test
```

2. **Install dependencies**
```bash
flutter pub get
```

3. **Firebase Setup**
- The project already includes `firebase_options.dart`
- Ensure your Firebase project has:
  - Authentication enabled
  - Firestore database created
  - Storage bucket configured
  - FCM enabled

4. **Run the app**
```bash
flutter run
```

## 📱 Features Walkthrough

### Onboarding
- 3-screen walkthrough explaining the platform
- "Win but never lose" concept introduction
- Beautiful animations and gradients
- Skip or complete flow

### Authentication
- Email/password registration
- Form validation
- 1000 credits welcome bonus
- Persistent login

### Betting Flow
1. Browse teams or events
2. Select a team to bet on
3. Enter bet amount (min: 10, max: 500)
4. Review potential win
5. Confirm bet
6. Track in "My Bets"

### No-Loss Mechanic
- **Win**: Receive `amount × odds`
- **Lose**: Keep your original `amount`
- **Net Effect**: Only gains, never losses!

### Chat Experience
- Open chat from live event
- Send messages in real-time
- See other users' messages
- Message history persisted

## 🎨 Custom Widgets

- `CustomButton`: Styled button with loading state
- `CustomTextField`: Form field with validation
- `GradientContainer`: Beautiful gradient backgrounds
- `LoadingWidget`: Consistent loading indicator
- `CustomErrorWidget`: Error display with retry
- `BetCard`: Bet display component
- `ChatWidget`: Real-time chat interface

## 🔧 Configuration

### Constants
All configurable values are in `lib/core/constants/`:
- **app_colors.dart**: Color palette
- **app_text_styles.dart**: Typography
- **app_strings.dart**: All text strings
- **app_constants.dart**: App-wide constants

### Theming
- Light and Dark themes
- Material 3 design
- Consistent color scheme
- Custom component themes

## 🧪 Testing

```bash
# Run tests
flutter test

# Run with coverage
flutter test --coverage

# Analyze code
flutter analyze
```

## 📦 Dependencies

### Core
- `firebase_core`: Firebase initialization
- `firebase_auth`: Authentication
- `cloud_firestore`: Database
- `firebase_storage`: File storage
- `firebase_messaging`: Push notifications

### State Management
- `flutter_bloc`: BLoC pattern
- `equatable`: Value equality
- `get_it`: Dependency injection
- `get`: Navigation & DI helper

### UI/UX
- `animations`: Smooth animations
- `lottie`: Complex animations
- `shimmer`: Loading effects
- `cached_network_image`: Image caching
- `smooth_page_indicator`: Page indicators
- `flutter_svg`: SVG support

### Utilities
- `intl`: Internationalization
- `uuid`: Unique identifiers
- `shared_preferences`: Local storage
- `connectivity_plus`: Network status

## 🎯 Project Highlights

### Clean Code
- SOLID principles
- Separation of concerns
- Reusable components
- Type-safe code

### Best Practices
- Error handling
- Loading states
- Input validation
- Responsive design
- Accessibility considerations

### Performance
- Lazy loading
- Image caching
- Stream optimization
- Efficient rebuilds

## 🔮 Future Enhancements

- [ ] Google/Apple Sign-In
- [ ] Video streaming integration
- [ ] Advanced statistics dashboard
- [ ] Social features (friends, leaderboards)
- [ ] In-app purchases for credits
- [ ] Multi-language support
- [ ] Referral system
- [ ] Push notification preferences
- [ ] Team creation by users
- [ ] Tournament mode

## 📄 License

This project is created for demonstration purposes.

## 👨‍💻 Author

Built with ❤️ using Flutter and Firebase

---

**Note**: This is a demonstration project showcasing Flutter development skills, Clean Architecture, Firebase integration, and modern UI/UX practices. The "no-loss" betting mechanic is a unique feature designed to create a positive user experience.
