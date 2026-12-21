import 'package:material_ui/material_ui.dart';

import '../../providers/app_state.dart';
import '../awareness/learn_hub_screen.dart';
import '../personal/personal_space_hub_screen.dart';
import '../prepare/prepare_hub_screen.dart';
import '../support/support_hub_screen.dart';
import 'home_dashboard_screen.dart';

class MainShell extends StatefulWidget {
  final AppState appState;

  const MainShell({super.key, required this.appState});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final pages = [
      HomeDashboardScreen(
        appState: widget.appState,
        onSwitchTab: (idx) => setState(() => _selectedIndex = idx),
      ),
      LearnHubScreen(appState: widget.appState),
      PrepareHubScreen(appState: widget.appState),
      SupportHubScreen(appState: widget.appState),
      PersonalSpaceHubScreen(appState: widget.appState),
    ];

    return Scaffold(
      body: IndexedStack(index: _selectedIndex, children: pages),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (idx) => setState(() => _selectedIndex = idx),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home_rounded),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.menu_book_outlined),
            selectedIcon: Icon(Icons.menu_book_rounded),
            label: 'Learn',
          ),
          NavigationDestination(
            icon: Icon(Icons.assignment_outlined),
            selectedIcon: Icon(Icons.assignment_rounded),
            label: 'Prepare',
          ),
          NavigationDestination(
            icon: Icon(Icons.health_and_safety_outlined),
            selectedIcon: Icon(Icons.health_and_safety_rounded),
            label: 'Support',
          ),
          NavigationDestination(
            icon: Icon(Icons.folder_shared_outlined),
            selectedIcon: Icon(Icons.folder_shared_rounded),
            label: 'My Space',
          ),
        ],
      ),
    );
  }
}
