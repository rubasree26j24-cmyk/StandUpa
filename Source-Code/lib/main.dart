import 'package:material_ui/material_ui.dart';
import 'app.dart';
import 'providers/app_state.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  final appState = AppState();
  appState.initialize();
  runApp(StandUpaApp(appState: appState));
}
