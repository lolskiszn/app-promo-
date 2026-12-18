import 'dart:async';
import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'screens/splash_screen.dart';
import 'constants/colors.dart';
import 'widgets/auth_guard.dart';
import 'screens/tools_hub_screen.dart';
import 'screens/main_chat_assistant_screen.dart';
import 'screens/settings_screen.dart';
import 'screens/pricing_screen.dart';
import 'screens/ai_image_generator_screen.dart';
import 'screens/headshots_screen.dart';
import 'screens/summarizer_screen.dart';
import 'screens/detector_screen.dart';
import 'screens/study_assistant_screen.dart';
import 'screens/code_assistant_screen.dart';
import 'screens/flashcard_assistant_screen.dart';

/// Maps URL route names (synced to the browser URL on web, so a refresh
/// restores the current screen) to top-level screens, gated by [AuthGuard].
Route<dynamic> _onGenerateRoute(RouteSettings settings) {
  final Widget child;
  switch (settings.name) {
    case '/chat':
      child = const MainChatAssistantScreen();
      break;
    case '/profile':
      child = const SettingsScreen();
      break;
    case '/pricing':
      child = const PricingScreen();
      break;
    case '/image-generator':
      child = const AiImageGeneratorScreen();
      break;
    case '/headshots':
      child = const HeadshotsScreen();
      break;
    case '/summarizer':
      child = const SummarizerScreen();
      break;
    case '/detector':
      child = const DetectorScreen();
      break;
    case '/study':
      child = const StudyAssistantScreen();
      break;
    case '/code':
      child = const CodeAssistantScreen();
      break;
    case '/flashcards':
      child = const FlashcardAssistantScreen();
      break;
    case '/tools':
    default:
      child = const ToolsHubScreen();
      break;
  }
  return PageRouteBuilder(
    settings: settings,
    transitionDuration: const Duration(milliseconds: 250),
    pageBuilder: (context, animation, secondaryAnimation) =>
        AuthGuard(child: child),
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      return FadeTransition(opacity: animation, child: child);
    },
  );
}

final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  await Supabase.initialize(
    url: 'https://nhrpqizxxqiiknwaaxlp.supabase.co',
    anonKey: 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Im5ocnBxaXp4eHFpaWtud2FheGxwIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NzIxMjUxMDgsImV4cCI6MjA4NzcwMTEwOH0.Tkm5JRnjbn-nSWvpRZWmoRCRvkhlmco8Q-fWMCXdKDQ',
  );

  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  StreamSubscription<AuthState>? _authSubscription;
  bool _hadSession = false;

  @override
  void initState() {
    super.initState();
    _authSubscription = Supabase.instance.client.auth.onAuthStateChange.listen((data) {
      if (data.session != null) _hadSession = true;
      // Only react to a sign-out that follows an established session in
      // this run. Boot-time events (initialSession with no session, or a
      // signedOut from discarding an expired stored session) must not
      // navigate: they race the splash screen's own navigation and reset
      // deep-linked routes. AuthGuard already shows the right screen
      // (hub for demo login, auth screen otherwise) in those cases.
      if (data.event == AuthChangeEvent.signedOut && _hadSession) {
        _hadSession = false;
        navigatorKey.currentState
            ?.pushNamedAndRemoveUntil('/tools', (route) => false);
      }
    });
  }

  @override
  void dispose() {
    _authSubscription?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Tech4All',
      navigatorKey: navigatorKey,
      debugShowCheckedModeBanner: false,
      builder: (context, child) {
        return Container(
          color: AppColors.backgroundDark,
          child: child!,
        );
      },
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: AppColors.primary),
        useMaterial3: true,
        scaffoldBackgroundColor: AppColors.backgroundLight,
      ),
      darkTheme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: AppColors.backgroundDark,
        colorScheme: ColorScheme.dark(
          primary: AppColors.primary,
          surface: AppColors.neutralSurface,
        ),
      ),
      themeMode: ThemeMode.dark, // Defaulting to dark based on screenshots
      onGenerateRoute: _onGenerateRoute,
      home: const SplashScreen(),
    );
  }
}

