class AppConstants {
  // App Info
  static const String appName = 'Naam Jap Sathi';
  static const String appVersion = '1.0.0';

  // Firestore Collections
  static const String collectionAllowedMembers = 'allowed_members';
  static const String collectionUsers = 'users';
  static const String collectionJapEntries = 'jap_entries';
  static const String collectionSettings = 'settings';

  // Default Values
  static const int defaultDailyTarget = 108;
  static const int maxMembers = 6;
  static const int beadsPerMala = 108;

  // SharedPreferences Keys
  static const String prefUserPhone = 'user_phone';
  static const String prefUserId = 'user_id';
  static const String prefUserName = 'user_name';
  static const String prefUserPhotoUrl = 'user_photo_url';
  static const String prefIsAdmin = 'is_admin';
  static const String prefLanguage = 'language';
  static const String prefReminders = 'reminders';
  static const String prefDailyTarget = 'daily_target';
  static const String prefNotificationPermission = 'notification_permission_granted';

  // Languages
  static const String languageHindi = 'hi';
  static const String languageEnglish = 'en';

  // Notification Channels
  static const String reminderChannelId = 'jap_reminders';
  static const String reminderChannelName = 'Jap Reminders';
  static const String reminderChannelDescription = 'Daily mantra jap reminders';

  // Routes
  static const String routeSplash = '/';
  static const String routePhoneLogin = '/phone-login';
  static const String routeOtpVerify = '/otp-verify';
  static const String routeProfileSetup = '/profile-setup';
  static const String routeHome = '/home';
  static const String routeGroup = '/group';
  static const String routeMemberDetail = '/member-detail';
  static const String routeHistory = '/history';
  static const String routeSettings = '/settings';
  static const String routeAdmin = '/admin';
  static const String routeReminders = '/reminders';
}