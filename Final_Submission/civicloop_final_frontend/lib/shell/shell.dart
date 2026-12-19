import 'package:flutter/material.dart';

import '../features/dashboard/dashboard_page.dart';
import '../features/map/map_page.dart';
import '../features/problems/reporting_pages.dart';

/// The persistent app frame. The four feature modules plug in two ways:
///  - as tabs in the bottom navigation (Dashboard, Neighbourhood, Report)
///  - as pushed routes (login, register, profile, leaderboard, new report,
///    problem detail)
/// Tabs embed the screens directly, so each developer owns their screens and
/// never has to touch the shell.
class Shell extends StatefulWidget {
  const Shell({super.key, required this.initial});
  final String initial;

  @override
  State<Shell> createState() => _ShellState();
}

class _ShellState extends State<Shell> {
  int _tab = 0;

  @override
  void initState() {
    super.initState();
    _tab = _indexFor(widget.initial);
  }

  static int _indexFor(String route) {
    switch (route) {
      case '/map':
        return 1;
      case '/report':
        return 2;
      default:
        return 0;
    }
  }

  void _go(String route) => Navigator.of(context).pushNamed(route);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final title = switch (_tab) {
      0 => 'Dashboard',
      1 => 'Neighbourhood',
      _ => 'Report',
    };
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            const Icon(Icons.forum, size: 22, color: Color(0xFF00796B)),
            const SizedBox(width: 8),
            Flexible(
              child: Text(
                title,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.emoji_events),
            tooltip: 'Daily quests',
            onPressed: () => _go('/quests'),
          ),
          IconButton(
            icon: const Icon(Icons.settings),
            tooltip: 'Settings',
            onPressed: () => _go('/settings'),
          ),
          IconButton(
            icon: const Icon(Icons.person),
            tooltip: 'Profile',
            onPressed: () => _go('/profile'),
          ),
        ],
      ),
      body: _body(),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _tab,
        selectedItemColor: theme.colorScheme.primary,
        unselectedItemColor: Colors.grey.shade600,
        type: BottomNavigationBarType.fixed,
        onTap: (i) => setState(() => _tab = i),
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.dashboard_outlined),
            activeIcon: Icon(Icons.dashboard),
            label: 'Dashboard',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.map_outlined),
            activeIcon: Icon(Icons.map),
            label: 'Neighbourhood',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.report_outlined),
            activeIcon: Icon(Icons.report),
            label: 'Report',
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _go('/report/new'),
        icon: const Icon(Icons.add_a_photo),
        label: const Text('Report'),
        backgroundColor: theme.colorScheme.primary,
      ),
    );
  }

  Widget _body() {
    switch (_tab) {
      case 0:
        return const DashboardPage();
      case 1:
        return const MapPage();
      default:
        return const ReportLanding();
    }
  }
}
