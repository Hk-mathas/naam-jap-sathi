import 'package:flutter/material.dart';

class AppLocalizations {
  final Locale locale;

  AppLocalizations(this.locale);

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate = _AppLocalizationsDelegate();

  String get languageCode => locale.languageCode;
  bool get isHindi => languageCode == 'hi';

  // Common
  String get appName => isHindi ? 'नाम जप साथी' : 'Naam Jap Sathi';
  String get ok => isHindi ? 'ठीक है' : 'OK';
  String get cancel => isHindi ? 'रद्द करें' : 'Cancel';
  String get save => isHindi ? 'सहेजें' : 'Save';
  String get edit => isHindi ? 'संपादित करें' : 'Edit';
  String get delete => isHindi ? 'हटाएं' : 'Delete';
  String get confirm => isHindi ? 'पुष्टि करें' : 'Confirm';
  String get back => isHindi ? 'वापस' : 'Back';
  String get next => isHindi ? 'आगे' : 'Next';
  String get skip => isHindi ? 'छोड़ें' : 'Skip';
  String get done => isHindi ? 'पूर्ण' : 'Done';
  String get loading => isHindi ? 'लोड हो रहा है...' : 'Loading...';
  String get error => isHindi ? 'त्रुटि' : 'Error';
  String get retry => isHindi ? 'पुनः प्रयास करें' : 'Retry';
  String get close => isHindi ? 'बंद करें' : 'Close';

  // Auth
  String get welcomeTitle => isHindi ? 'सत्संग की जय' : 'Satsang Ki Jai';
  String get welcomeSubtitle => isHindi ? 'नाम जप साथी में आपका स्वागत है' : 'Welcome to Naam Jap Sathi';
  String get enterPhone => isHindi ? 'अपना फोन नंबर दर्ज करें' : 'Enter your phone number';
  String get phoneHint => isHindi ? 'फोन नंबर' : 'Phone Number';
  String get sendOtp => isHindi ? 'OTP भेजें' : 'Send OTP';
  String get otpSent => isHindi ? 'OTP भेज दिया गया है' : 'OTP sent';
  String get enterOtp => isHindi ? 'OTP दर्ज करें' : 'Enter OTP';
  String get otpHint => isHindi ? '6 अंकों का कोड' : '6-digit code';
  String get verifyOtp => isHindi ? 'OTP सत्यापित करें' : 'Verify OTP';
  String get resendOtp => isHindi ? 'OTP पुनः भेजें' : 'Resend OTP';
  String get otpResendTimer => isHindi ? 'सेकंड में पुनः भेजें' : 'seconds to resend';
  String get invalidOtp => isHindi ? 'गलत OTP' : 'Invalid OTP';
  String get phoneNotAllowed => isHindi ? 'आप इस समूह के सदस्य नहीं हैं' : 'You are not a member of this group';
  String get contactAdmin => isHindi ? 'एडमिन से संपर्क करें' : 'Contact Admin';
  String get enterName => isHindi ? 'अपना नाम दर्ज करें' : 'Enter your name';
  String get nameHint => isHindi ? 'नाम' : 'Name';
  String get addPhoto => isHindi ? 'फोटो जोड़ें' : 'Add Photo';
  String get continueBtn => isHindi ? 'जारी रखें' : 'Continue';
  String get profileSetup => isHindi ? 'प्रोफाइल सेटअप' : 'Profile Setup';

  // Home
  String get greeting => isHindi ? 'सत्संग की जय' : 'Satsang Ki Jai';
  String get radheRadhe => isHindi ? 'राधे राधे' : 'Radhe Radhe';
  String get todaysJap => isHindi ? 'आज का जप' : 'Today\'s Jap';
  String get dailyTarget => isHindi ? 'दैनिक लक्ष्य' : 'Daily Target';
  String get malaCount => isHindi ? 'माला' : 'Mala';
  String get beads => isHindi ? 'मनके' : 'Beads';
  String get addJap => isHindi ? 'जप जोड़ें' : 'Add Jap';
  String get customCount => isHindi ? 'अन्य संख्या' : 'Custom Count';
  String get undo => isHindi ? 'पूर्ववत करें' : 'Undo';
  String get streak => isHindi ? 'लगातार दिन' : 'Streak';
  String get totalLifetime => isHindi ? 'कुल जप' : 'Total Lifetime';
  String get thisWeek => isHindi ? 'इस सप्ताह' : 'This Week';
  String get thisMonth => isHindi ? 'इस महीने' : 'This Month';
  String get tapToAdd => isHindi ? 'टैप करके जप जोड़ें' : 'Tap to add jap';
  String get malaCompleted => isHindi ? 'एक माला पूरी हुई!' : 'One mala completed!';
  String get targetAchieved => isHindi ? 'लक्ष्य पूरा हुआ!' : 'Target achieved!';
  String get keepGoing => isHindi ? 'जारी रखें' : 'Keep going';

  // Group
  String get groupTitle => isHindi ? 'समूह' : 'Group';
  String get members => isHindi ? 'सदस्य' : 'Members';
  String get leaderboard => isHindi ? 'लीडरबोर्ड' : 'Leaderboard';
  String get today => isHindi ? 'आज' : 'Today';
  String get week => isHindi ? 'सप्ताह' : 'Week';
  String get month => isHindi ? 'महीना' : 'Month';
  String get allTime => isHindi ? 'सभी समय' : 'All Time';
  String get groupTotal => isHindi ? 'आज समूह ने कुल' : 'Group total today';
  String get japDone => isHindi ? 'जप किए' : 'jap done';
  String get viewDetails => isHindi ? 'विवरण देखें' : 'View Details';
  String get progress => isHindi ? 'प्रगति' : 'Progress';
  String get noMembers => isHindi ? 'कोई सदस्य नहीं' : 'No members';

  // History
  String get historyTitle => isHindi ? 'मेरा रिकॉर्ड' : 'My Record';
  String get calendar => isHindi ? 'कैलेंडर' : 'Calendar';
  String get list => isHindi ? 'सूची' : 'List';
  String get charts => isHindi ? 'चार्ट्स' : 'Charts';
  String get exportPdf => isHindi ? 'PDF निर्यात करें' : 'Export PDF';
  String get shareImage => isHindi ? 'इमेज शेयर करें' : 'Share Image';
  String get completed => isHindi ? 'पूर्ण' : 'Completed';
  String get partial => isHindi ? 'आंशिक' : 'Partial';
  String get none => isHindi ? 'कोई नहीं' : 'None';
  String get date => isHindi ? 'तारीख' : 'Date';
  String get count => isHindi ? 'संख्या' : 'Count';
  String get time => isHindi ? 'समय' : 'Time';
  String get weeklyChart => isHindi ? 'साप्ताहिक चार्ट' : 'Weekly Chart';
  String get monthlyChart => isHindi ? 'मासिक चार्ट' : 'Monthly Chart';
  String get noData => isHindi ? 'कोई डेटा नहीं' : 'No Data';

  // Reminders
  String get remindersTitle => isHindi ? 'रिमाइंडर' : 'Reminders';
  String get addReminder => isHindi ? 'रिमाइंडर जोड़ें' : 'Add Reminder';
  String get reminderTime => isHindi ? 'समय' : 'Time';
  String get reminderMessage => isHindi ? 'संदेश' : 'Message';
  String get messageHint => isHindi ? 'कस्टम संदेश' : 'Custom message';
  String get defaultMessage => isHindi ? 'जप का समय हो गया' : 'Jap ka samay ho gaya';
  String get eveningOnly => isHindi ? 'केवल शाम (लक्ष्य अधूरा होने पर)' : 'Evening only (if target incomplete)';
  String get enableReminders => isHindi ? 'रिमाइंडर सक्षम करें' : 'Enable Reminders';
  String get notificationPermission => isHindi ? 'सूचना अनुमति' : 'Notification Permission';
  String get grantPermission => isHindi ? 'अनुमति दें' : 'Grant Permission';
  String get batteryOptimization => isHindi ? 'बैटरी ऑप्टिमाइज़ेशन बंद करें' : 'Disable Battery Optimization';
  String get reminderAdded => isHindi ? 'रिमाइंडर जोड़ा गया' : 'Reminder added';
  String get reminderDeleted => isHindi ? 'रिमाइंडर हटाया गया' : 'Reminder deleted';

  // Settings
  String get settingsTitle => isHindi ? 'सेटिंग्स' : 'Settings';
  String get language => isHindi ? 'भाषा' : 'Language';
  String get hindi => isHindi ? 'हिंदी' : 'Hindi';
  String get english => isHindi ? 'अंग्रेजी' : 'English';
  String get dailyTargetSetting => isHindi ? 'दैनिक लक्ष्य' : 'Daily Target';
  String get targetHint => isHindi ? 'लक्ष्य दर्ज करें' : 'Enter target';
  String get profile => isHindi ? 'प्रोफाइल' : 'Profile';
  String get editProfile => isHindi ? 'प्रोफाइल संपादित करें' : 'Edit Profile';
  String get changePhoto => isHindi ? 'फोटो बदलें' : 'Change Photo';
  String get logout => isHindi ? 'लॉगआउट' : 'Logout';
  String get about => isHindi ? 'इस ऐप के बारे में' : 'About';
  String get version => isHindi ? 'संस्करण' : 'Version';
  String get privacyPolicy => isHindi ? 'गोपनीयता नीति' : 'Privacy Policy';
  String get termsOfService => isHindi ? 'सेवा की शर्तें' : 'Terms of Service';

  // Admin
  String get adminTitle => isHindi ? 'एडमिन पैनल' : 'Admin Panel';
  String get manageMembers => isHindi ? 'सदस्य प्रबंधित करें' : 'Manage Members';
  String get addMember => isHindi ? 'सदस्य जोड़ें' : 'Add Member';
  String get removeMember => isHindi ? 'हटाएं' : 'Remove';
  String get setTarget => isHindi ? 'लक्ष्य सेट करें' : 'Set Target';
  String get memberPhone => isHindi ? 'सदस्य का फोन नंबर' : 'Member Phone Number';
  String get memberName => isHindi ? 'सदस्य का नाम' : 'Member Name';
  String get memberTarget => isHindi ? 'दैनिक लक्ष्य' : 'Daily Target';
  String get maxMembersReached => isHindi ? 'अधिकतम 6 सदस्य हो सकते हैं' : 'Maximum 6 members allowed';
  String get memberAdded => isHindi ? 'सदस्य जोड़ा गया' : 'Member added';
  String get memberRemoved => isHindi ? 'सदस्य हटाया गया' : 'Member removed';
  String get targetUpdated => isHindi ? 'लक्ष्य अपडेट किया गया' : 'Target updated';
  String get currentMembers => isHindi ? 'वर्तमान सदस्य' : 'Current Members';
  String get adminOnly => isHindi ? 'केवल एडमिन के लिए' : 'Admin only';

  // Errors
  String get networkError => isHindi ? 'नेटवर्क त्रुटि' : 'Network error';
  String get serverError => isHindi ? 'सर्वर त्रुटि' : 'Server error';
  String get unknownError => isHindi ? 'अज्ञात त्रुटि' : 'Unknown error';
  String get tryAgain => isHindi ? 'फिर से कोशिश करें' : 'Try again';
  String get permissionDenied => isHindi ? 'अनुमति अस्वीकृत' : 'Permission denied';
  String get storageError => isHindi ? 'स्टोरेज त्रुटि' : 'Storage error';
  String get authError => isHindi ? 'प्रमाणीकरण त्रुटि' : 'Authentication error';
}

class _AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) => ['en', 'hi'].contains(locale.languageCode);

  @override
  Future<AppLocalizations> load(Locale locale) async => AppLocalizations(locale);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}