class AppConstants {
  // App Info
  static const String appName = 'Finora';
  static const String appVersion = '1.0.0';
  
  // Database
  static const String databaseName = 'finora.db';
  static const int databaseVersion = 1;
  
  // Table Names
  static const String usersTable = 'users';
  static const String emiTable = 'emi_records';
  static const String expensesTable = 'expenses';
  static const String cibilTable = 'cibil_scores';
  
  // Shared Preferences Keys
  static const String isFirstLaunch = 'is_first_launch';
  static const String isLoggedIn = 'is_logged_in';
  static const String currentUserId = 'current_user_id';
  static const String userToken = 'user_token';
  
  // Animation Durations
  static const Duration shortAnimation = Duration(milliseconds: 300);
  static const Duration mediumAnimation = Duration(milliseconds: 500);
  static const Duration longAnimation = Duration(milliseconds: 800);
  
  // UI Constants
  static const double defaultPadding = 16.0;
  static const double smallPadding = 8.0;
  static const double largePadding = 24.0;
  static const double borderRadius = 12.0;
  static const double largeBorderRadius = 16.0;
  
  // Robot Messages
  static const String splashMessage = "Hello! I'm FinBot, here to guide you in finance, EMI handling, and CIBIL score management.";
  static const String loginMessage = "Use your registered email and password to log in.";
  static const String signupMessage = "Sign up to start tracking your money smarter.";
  static const String emiMessage = "Track your EMI payments easily.";
  static const String expensesMessage = "Manage daily spending smartly.";
  static const String creditScoreMessage = "Learn how your CIBIL score works.";
  
  // Validation
  static const int minPasswordLength = 8;
  static const int maxPasswordLength = 50;
  static const int minNameLength = 2;
  static const int maxNameLength = 50;
  static const int phoneNumberLength = 10;
}
