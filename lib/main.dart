import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:naam_jap_sathi/core/providers/app_providers.dart';
import 'package:naam_jap_sathi/features/auth/presentation/splash_screen.dart';
import 'package:naam_jap_sathi/features/auth/presentation/profile_setup_screen.dart';
import 'package:naam_jap_sathi/features/auth/presentation/otp_verify_screen.dart';
import 'package:naam_jap_sathi/features/auth/presentation/phone_login_screen.dart';
import 'package:naam_jap_sathi/features/home/presentation/home_screen.dart';
import 'package:naam_jap_sathi/features/group/presentation/group_screen.dart';
import 'package:naam_jap_sathi/features/history/presentation/history_screen.dart';
import 'package:naam_jap_sathi/features/settings/presentation/settings_screen.dart';
import 'package:naam_jap_sathi/features/admin/presentation/admin_screen.dart';
import 'package:naam_jap_sathi/features/reminders/presentation/reminders_screen.dart';
import 'package:naam_jap_sathi/shared/constants/app_constants.dart';
import 'package:naam_jap_sathi/shared/constants/app_theme.dart';
import 'package:naam_jap_sathi/shared/utils/app_localizations.dart';
import 'package:naam_jap_sathi/shared/utils/hive_init.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  await initHive();
  runApp(const ProviderScope(child: NaamJapSathiApp()));
}

class NaamJapSathiApp extends ConsumerWidget {
  const NaamJapSathiApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Check if app is initialized
    final initialized = ref.watch(appInitializedProvider);
    if (!initialized) {
      return const MaterialApp(
        home: SplashScreen(),
        debugShowCheckedModeBanner: false,
      );
    }

    // Check auth state
    final authState = ref.watch(authStateProvider).value;
    if (authState == null) {
      return const MaterialApp(
        home: SplashScreen(),
        debugShowCheckedModeBanner: false,
      );
    }

    // Authenticated - return main app with routes
    return MaterialApp(
      title: AppConstants.appName,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: AppTheme.saffron),
        scaffoldBackgroundColor: AppTheme.cream,
        fontFamily: 'Poppins',
      ),
      darkTheme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: AppTheme.saffron),
        brightness: Brightness.dark,
        scaffoldBackgroundColor: AppTheme.deepMaroon,
        fontFamily: 'Poppins',
      ),
      localizationsDelegates: const [AppLocalizations.delegate],
      supportedLocales: const [Locale('en'), Locale('hi')],
      locale: ref.watch(languageProvider).isEmpty
          ? const Locale('en')
          : Locale(ref.watch(languageProvider)),
      onGenerateRoute: (settings) {
        final args = settings.arguments as Map<String, dynamic>?;
        final path = settings.name;

        if (path == AppConstants.routeSplash ||
            path == AppConstants.routePhoneLogin ||
            path == AppConstants.routeOtpVerify ||
            path == AppConstants.routeProfileSetup) {
          return _buildAuthRoute(settings);
        }

        if (path == AppConstants.routeHome) {
          return MaterialPageRoute(builder: (context) => const HomeScreen());
        }
        if (path == AppConstants.routeGroup) {
          return MaterialPageRoute(builder: (context) => const GroupScreen());
        }
        if (path == AppConstants.routeHistory) {
          return MaterialPageRoute(builder: (context) => const HistoryScreen());
        }
        if (path == AppConstants.routeSettings) {
          return MaterialPageRoute(builder: (context) => const SettingsScreen());
        }
        if (path == AppConstants.routeAdmin) {
          return MaterialPageRoute(builder: (context) => const AdminScreen());
        }
        if (path == AppConstants.routeReminders) {
          return MaterialPageRoute(builder: (context) => const RemindersScreen());
        }

        return const MaterialPageRoute(
          builder: (context) => Scaffold(
            body: Center(child: Text('Unknown route')),
          ),
        );
      },
      initialRoute: AppConstants.routeHome,
      debugShowCheckedModeBanner: false,
    );
  }

  Route _buildAuthRoute(RouteSettings settings) {
    final args = settings.arguments as Map<String, dynamic>?;
    final initialRoute = args?['initialRoute'] as String? ?? AppConstants.routePhoneLogin;

    return MaterialPageRoute(
      builder: (context) {
        if (initialRoute == AppConstants.routePhoneLogin) {
          return const PhoneLoginScreen();
        } else if (initialRoute == AppConstants.routeOtpVerify) {
          final phone = args?['phoneNumber'] as String?;
          final verificationId = args?['verificationId'] as String?;
          final resendToken = args?['resendToken'] as int?;
          if (phone != null && verificationId != null && resendToken != null) {
            return OtpVerifyScreen(
              phoneNumber: phone,
              verificationId: verificationId,
              resendToken: resendToken,
            );
          }
          return const PhoneLoginScreen();
        } else if (initialRoute == AppConstants.routeProfileSetup) {
          return const ProfileSetupScreen();
        }
        return const PhoneLoginScreen();
      },
    );
  }
}