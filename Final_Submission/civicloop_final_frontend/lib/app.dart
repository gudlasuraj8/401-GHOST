import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'core/app_state.dart';
import 'features/auth/auth_pages.dart';
import 'features/auth/registration_pages.dart';
import 'features/auth/profile_pages.dart';
import 'features/dashboard/quests_page.dart';
import 'features/dashboard/impact_page.dart';
import 'features/dashboard/waste_scanner_page.dart';
import 'features/dashboard/waste_transformation_page.dart';
import 'features/problems/reporting_pages.dart';
import 'features/settings/settings_page.dart';
import 'services/services.dart';
import 'shell/shell.dart';

class CivicLoopApp extends StatefulWidget {
  const CivicLoopApp({super.key, this.auth});
  final AuthService? auth;
  @override
  State<CivicLoopApp> createState() => _CivicLoopAppState();
}

class _CivicLoopAppState extends State<CivicLoopApp> {
  late final AuthService _auth;

  @override
  void initState() {
    super.initState();
    _auth = widget.auth ?? AuthService();
    if (_auth.loading) _auth.restore();
  }

  @override
  void dispose() {
    if (widget.auth == null) _auth.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider<AuthService>.value(value: _auth),
        ChangeNotifierProvider(create: (_) => ThemeService()),
        ChangeNotifierProvider<SoundService>.value(
            value: SoundService.instance),
      ],
      child: Consumer2<AuthService, ThemeService>(
        builder: (context, auth, themeService, _) {
          final session = auth.session;
          final db = session?.database ?? DatabaseService.instance;
          final authenticated = session != null;
          final sessionKey = ValueKey(
              session?.id ?? (auth.loading ? 'loading' : 'signed-out'));
          // A new auth session gets a fresh navigator and app state. The old
          // dashboard cannot be recovered by pressing the browser's Back button.
          return MultiProvider(
            key: sessionKey,
            providers: [
              ChangeNotifierProvider(
                  create: (_) => AppState(
                        initialUser: session?.profile,
                        initialPoints: session?.points,
                        initialXp: session?.xp ?? 0,
                        database: db,
                      )),
              Provider(create: (_) => AiProblemDetector()),
              Provider(create: (_) => GpsService()),
              Provider(create: (_) => MapService()),
              Provider(create: (_) => ComplaintService()),
              Provider(create: (_) => WasteScanner()),
              Provider(create: (_) => WasteTransformation()),
              Provider(create: (_) => LeaderboardService()),
              Provider(create: (_) => RewardService()),
              Provider<DatabaseService>.value(value: db),
              Provider(create: (_) => QuestService(db: db)),
              Provider(create: (_) => ImpactService(db: db)),
            ],
            child: MaterialApp(
              title: 'CivicLoop',
              debugShowCheckedModeBanner: false,
              themeMode: themeService.mode,
              theme: themeService.lightTheme,
              darkTheme: themeService.darkTheme,
              // A protected deep link must never initialise an unsigned-in page.
              initialRoute: '/',
              home: auth.loading
                  ? const Scaffold(
                      body: Center(child: CircularProgressIndicator()))
                  : authenticated
                      ? const Shell(initial: '/dashboard')
                      : const LoginPage(),
              routes: {
                '/login': (_) => authenticated
                    ? const Shell(initial: '/dashboard')
                    : const LoginPage(),
                '/register': (_) => authenticated
                    ? const Shell(initial: '/dashboard')
                    : const RegistrationPage(),
                if (authenticated) ...{
                  '/profile': (_) => const ProfilePage(),
                  '/leaderboard': (_) => const LeaderboardPage(),
                  '/dashboard': (_) => const Shell(initial: '/dashboard'),
                  '/quests': (_) => const QuestsPage(),
                  '/impact': (_) => const ImpactPage(),
                  '/waste/scan': (_) => const WasteScannerPage(),
                  '/waste/transform': (_) => const WasteTransformationPage(),
                  '/report': (_) => const Shell(initial: '/report'),
                  '/report/new': (_) => const NewReportPage(),
                  '/report/detail': (_) => const ProblemDetailPage(),
                  '/map': (_) => const Shell(initial: '/map'),
                  '/settings': (_) => const SettingsPage(),
                },
              },
              onUnknownRoute: (_) => MaterialPageRoute<void>(
                builder: (_) => authenticated
                    ? const Shell(initial: '/dashboard')
                    : const LoginPage(),
              ),
            ),
          );
        },
      ),
    );
  }
}
