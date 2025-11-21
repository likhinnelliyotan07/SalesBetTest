/// App Constants
/// Application-wide constant values
class AppConstants {
  AppConstants._();

  // API & Environment
  static const String environment = String.fromEnvironment(
    'ENVIRONMENT',
    defaultValue: 'development',
  );

  // Pagination
  static const int defaultPageSize = 20;
  static const int maxPageSize = 100;

  // Credits & Betting
  static const int signupBonusCredits = 1000;
  static const int dailyBonusCredits = 100;
  static const int minBetAmount = 10;
  static const int maxBetAmount = 500;
  static const double defaultWinMultiplier = 2.0;

  // Timeouts
  static const Duration apiTimeout = Duration(seconds: 30);
  static const Duration shortTimeout = Duration(seconds: 10);
  static const Duration longTimeout = Duration(minutes: 2);

  // Animation Durations
  static const Duration shortAnimation = Duration(milliseconds: 200);
  static const Duration mediumAnimation = Duration(milliseconds: 300);
  static const Duration longAnimation = Duration(milliseconds: 500);

  // Cache Durations
  static const Duration shortCache = Duration(minutes: 5);
  static const Duration mediumCache = Duration(minutes: 30);
  static const Duration longCache = Duration(hours: 24);

  // Image Sizes
  static const int thumbnailSize = 150;
  static const int mediumImageSize = 500;
  static const int largeImageSize = 1024;

  // Local Storage Keys
  static const String keyThemeMode = 'theme_mode';
  static const String keyLanguage = 'language';
  static const String keyOnboardingComplete = 'onboarding_complete';
  static const String keyFirstLaunch = 'first_launch';
  static const String keyLastBonusClaim = 'last_bonus_claim';
  static const String keyNotificationsEnabled = 'notifications_enabled';

  // Firestore Collections
  static const String usersCollection = 'users';
  static const String teamsCollection = 'teams';
  static const String eventsCollection = 'events';
  static const String betsCollection = 'bets';
  static const String chatsCollection = 'chats';
  static const String messagesCollection = 'messages';
  static const String achievementsCollection = 'achievements';
  static const String transactionsCollection = 'transactions';

  // Firebase Storage Paths
  static const String profileImagesPath = 'profile_images';
  static const String teamLogosPath = 'team_logos';
  static const String eventThumbnailsPath = 'event_thumbnails';

  // Event Status
  static const String eventStatusUpcoming = 'upcoming';
  static const String eventStatusLive = 'live';
  static const String eventStatusCompleted = 'completed';
  static const String eventStatusCancelled = 'cancelled';

  // Bet Status
  static const String betStatusActive = 'active';
  static const String betStatusWon = 'won';
  static const String betStatusLost = 'lost';
  static const String betStatusRefunded = 'refunded';

  // Achievement Types
  static const String achievementFirstBet = 'first_bet';
  static const String achievementFirstWin = 'first_win';
  static const String achievementBigWinner = 'big_winner';
  static const String achievementLoyalFan = 'loyal_fan';
  static const String achievementSocialButterfly = 'social_butterfly';
  static const String achievementStreakMaster = 'streak_master';

  // Regex Patterns
  static final RegExp emailRegex = RegExp(
    r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
  );
  
  static final RegExp passwordRegex = RegExp(
    r'^(?=.*[A-Za-z])(?=.*\d)[A-Za-z\d@$!%*#?&]{8,}$',
  );

  // URLs
  static const String termsUrl = 'https://example.com/terms';
  static const String privacyUrl = 'https://example.com/privacy';
  static const String supportUrl = 'https://example.com/support';
}

