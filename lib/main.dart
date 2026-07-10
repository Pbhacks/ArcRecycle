import "package:easy_localization/easy_localization.dart";
import "package:flutter/material.dart";
import "package:flutter/services.dart";
import "package:provider/provider.dart";
import "core/config/languages.dart";
import "core/services/hive_service.dart";
import "core/services/history_service.dart";
import "presentation/providers/theme_provider.dart";
import "presentation/providers/language_provider.dart";
import "presentation/providers/rule_provider.dart";
import "presentation/providers/classifier_provider.dart";
import "presentation/providers/stats_provider.dart";
import "presentation/providers/user_profile_provider.dart";
import "presentation/providers/notification_provider.dart";
import "presentation/screens/onboarding_screen.dart";
import "presentation/screens/camera_screen.dart";
import "presentation/screens/result_screen.dart";
import "presentation/screens/rules_screen.dart";
import "presentation/screens/dashboard_screen.dart";
import "presentation/screens/achievements_screen.dart";
import "presentation/screens/language_screen.dart";
import "presentation/screens/theme_screen.dart";
import "presentation/screens/settings_screen.dart";
import "presentation/screens/tutorial_screen.dart";
import "presentation/screens/challenges_screen.dart";
import "presentation/screens/leaderboard_screen.dart";
import "presentation/screens/history_screen.dart";

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();
  await HiveService.init();
  
  // Initialize history service
  await HistoryService().initialize();
  
  // Set system UI overlay style for premium feel
  SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
    statusBarColor: Colors.transparent,
    statusBarIconBrightness: Brightness.light,
    systemNavigationBarColor: Colors.black,
    systemNavigationBarIconBrightness: Brightness.light,
  ));
  
  runApp(
    EasyLocalization(
      supportedLocales: supportedLocales,
      path: "assets/translations",
      assetLoader: const LangAssetLoader(),
      fallbackLocale: supportedLocales.first,
      child: const BinGoldApp(),
    ),
  );
}

class BinGoldApp extends StatelessWidget {
  const BinGoldApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ThemeProvider()..load()),
        ChangeNotifierProvider(create: (_) => LanguageProvider(context.locale)..load()),
        ChangeNotifierProvider(create: (_) => RuleProvider()..bootstrap()),
        ChangeNotifierProvider(create: (_) => StatsProvider()..bootstrap()),
        ChangeNotifierProvider(create: (_) => ClassifierProvider()),
        ChangeNotifierProvider(create: (_) => UserProfileProvider()..bootstrap()),
        ChangeNotifierProvider(create: (_) => NotificationProvider()..bootstrap()),
      ],
      child: Consumer2<ThemeProvider, LanguageProvider>(
        builder: (_, theme, lang, __) {
          return MaterialApp(
            title: "BinGold",
            debugShowCheckedModeBanner: false,
            theme: theme.currentTheme,
            locale: lang.locale,
            localizationsDelegates: context.localizationDelegates,
            supportedLocales: context.supportedLocales,
            home: const OnboardingScreen(),
            routes: {
              "/camera": (_) => const CameraScreen(),
              "/result": (_) => const ResultScreen(),
              "/rules": (_) => const RulesScreen(),
              "/dashboard": (_) => const DashboardScreen(),
              "/achievements": (_) => const AchievementsScreen(),
              "/language": (_) => const LanguageScreen(),
              "/theme": (_) => const ThemeScreen(),
              "/settings": (_) => const SettingsScreen(),
              "/tutorial": (_) => const TutorialScreen(),
              "/challenges": (_) => const ChallengesScreen(),
              "/leaderboard": (_) => const LeaderboardScreen(),
              "/history": (_) => const HistoryScreen(),
            },
          );
        },
      ),
    );
  }
}
