import 'package:material_ui/material_ui.dart';

import 'core/constants/app_constants.dart';
import 'core/theme/app_theme.dart';
import 'providers/app_state.dart';
import 'screens/auth/auth_screen.dart';
import 'screens/auth/splash_screen.dart';
import 'screens/auth/welcome_screen.dart';
import 'screens/dashboard/main_shell.dart';

class StandUpaApp extends StatelessWidget {
  final AppState appState;

  const StandUpaApp({super.key, required this.appState});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: appState,
      builder: (context, _) {
        return MaterialApp(
          title: AppConstants.appName,
          debugShowCheckedModeBanner: false,
          theme: AppTheme.lightTheme(),
          darkTheme: AppTheme.darkTheme(),
          themeMode: appState.themeMode,
          home: _resolveHome(),
        );
      },
    );
  }

  Widget _resolveHome() {
    if (!appState.isInitialized) {
      return const SplashScreen();
    }
    if (!appState.onboardingSeen) {
      return WelcomeScreen(appState: appState);
    }
    if (!appState.isLoggedIn) {
      return AuthScreen(appState: appState);
    }
    return MainShell(appState: appState);
  }
}
