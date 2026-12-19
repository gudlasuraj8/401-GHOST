import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../core/app_state.dart';
import '../../core/theme.dart';
import '../../services/services.dart';
import '../../shared/widgets.dart';

/// Settings — theme, sounds, account, about.
class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final themeService = context.watch<ThemeService>();
    final soundService = context.watch<SoundService>();
    final user = context.watch<AppState>().user;

    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(12, 8, 12, 96),
        children: [
          // Account section
          SectionHeader(title: 'Account'),
          Card(
            child: Column(
              children: [
                ListTile(
                  leading: CircleAvatar(
                    backgroundColor: AppTheme.primary,
                    child: Text(
                      user.initial,
                      style: const TextStyle(color: Colors.white, fontSize: 20),
                    ),
                  ),
                  title: Text(
                    user.name,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Text(
                    '${user.email} · ${user.neighbourhood}, ${user.city}',
                  ),
                  trailing: FilledButton.tonal(
                    child: const Text('Edit'),
                    onPressed: () =>
                        Navigator.of(context).pushNamed('/profile'),
                  ),
                ),
                ListTile(
                  leading: const Icon(
                    Icons.workspace_premium,
                    color: AppTheme.accent,
                  ),
                  title: const Text('Civic Points'),
                  subtitle: Text('${user.points} pts · Rank #${user.rank}'),
                  trailing: FilledButton.tonal(
                    child: const Text('Leaderboard'),
                    onPressed: () =>
                        Navigator.of(context).pushNamed('/leaderboard'),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),

          // Theme section
          SectionHeader(title: 'Appearance'),
          Card(
            child: Column(
              children: [
                // Theme mode
                ListTile(
                  leading: Icon(
                    themeService.mode == ThemeMode.dark
                        ? Icons.dark_mode
                        : Icons.light_mode,
                    color: AppTheme.primary,
                  ),
                  title: const Text('Theme Mode'),
                  subtitle: Text(_modeLabel(themeService.mode)),
                  trailing: DropdownButton<ThemeMode>(
                    value: themeService.mode,
                    onChanged: (m) => themeService.setMode(m!),
                    items: ThemeMode.values
                        .map(
                          (m) => DropdownMenuItem(
                            value: m,
                            child: Text(_modeLabel(m)),
                          ),
                        )
                        .toList(),
                  ),
                ),
                const Divider(height: 1),
                // Theme skin
                ListTile(
                  leading: Icon(themeService.skin.icon, color: AppTheme.accent),
                  title: const Text('Colour Skin'),
                  subtitle: Text(themeService.skin.label),
                  trailing: DropdownButton<ThemeSkin>(
                    value: themeService.skin,
                    onChanged: (s) => themeService.setSkin(s!),
                    items: ThemeSkin.values
                        .map(
                          (s) => DropdownMenuItem(
                            value: s,
                            child: Row(
                              children: [
                                Icon(s.icon, size: 18, color: AppTheme.primary),
                                const SizedBox(width: 8),
                                Text(s.label),
                              ],
                            ),
                          ),
                        )
                        .toList(),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),

          // Sounds section
          SectionHeader(title: 'Sounds & Haptics'),
          Card(
            child: Column(
              children: [
                SwitchListTile(
                  secondary: const Icon(
                    Icons.volume_up,
                    color: AppTheme.primary,
                  ),
                  title: const Text('Sound Effects'),
                  subtitle: const Text(
                    'Clicks, success chimes, level-up fanfares',
                  ),
                  value: soundService.enabled,
                  onChanged: (v) => soundService.enabled = v,
                  activeColor: AppTheme.accent,
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.tune, color: AppTheme.primary),
                  title: const Text('Volume'),
                  subtitle: Text('${(soundService.volume * 100).round()}%'),
                  trailing: SizedBox(
                    width: 150,
                    child: Slider(
                      value: soundService.volume,
                      onChanged: (v) => soundService.volume = v,
                      activeColor: AppTheme.accent,
                      min: 0,
                      max: 1,
                      divisions: 10,
                      label: '${(soundService.volume * 100).round()}%',
                    ),
                  ),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(
                    Icons.music_note,
                    color: AppTheme.primary,
                  ),
                  title: const Text('Test Sounds'),
                  onTap: () => _testSounds(context, soundService),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),

          Card(
            child: ListTile(
              leading: const Icon(Icons.share),
              title: const Text('Share CivicLoop invitation'),
              onTap: () async {
                final quest = context.read<QuestService>();
                await Clipboard.setData(
                  const ClipboardData(
                    text:
                        'Join me in making our neighbourhood cleaner with CivicLoop!',
                  ),
                );
                await quest.recordProgress('q5', token: 'invitation');
                if (context.mounted)
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text(
                        'Invitation copied. Paste it in a message.',
                      ),
                    ),
                  );
              },
            ),
          ),
          // Data & Privacy
          SectionHeader(title: 'Data & Privacy'),
          Card(
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(Icons.storage, color: AppTheme.primary),
                  title: const Text('Local Data'),
                  subtitle: const Text(
                    'View and clear cached data (offline mode)',
                  ),
                  trailing: FilledButton.tonal(
                    child: const Text('Manage'),
                    onPressed: () => _showDataDialog(context),
                  ),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(
                    Icons.privacy_tip,
                    color: AppTheme.primary,
                  ),
                  title: const Text('Privacy Policy'),
                  onTap: () => showDialog(
                    context: context,
                    builder: (ctx) => const AlertDialog(
                      title: Text('Privacy information'),
                      content: Text(
                        'This demo stores activity counters, settings, quest claims and points on this device. If you configure an AI backend and press Identify, the app sends your selected photo and description to that server. Images on demo cards are illustrative remote images.',
                      ),
                    ),
                  ),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(
                    Icons.description,
                    color: AppTheme.primary,
                  ),
                  title: const Text('Terms of Service'),
                  onTap: () => showDialog(
                    context: context,
                    builder: (ctx) => const AlertDialog(
                      title: Text('Demo terms'),
                      content: Text(
                        'CivicLoop is a demonstration application. Reports and RSVPs are not sent to civic authorities. Rewards and impact figures are illustrative.',
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),

          // About
          SectionHeader(title: 'About'),
          Card(
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(
                    Icons.info_outline,
                    color: AppTheme.primary,
                  ),
                  title: const Text('Version'),
                  subtitle: const Text('1.0.0 (Yugmora Hackathon Build)'),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.code, color: AppTheme.primary),
                  title: const Text('Open Source Licenses'),
                  onTap: () => _launch('https://flutter.dev/licenses'),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(
                    Icons.bug_report,
                    color: AppTheme.primary,
                  ),
                  title: const Text('Report a Bug'),
                  onTap: () => showDialog(
                    context: context,
                    builder: (ctx) => const AlertDialog(
                      title: Text('Report a bug'),
                      content: Text(
                        'Contact your project maintainer with the steps to reproduce the issue.',
                      ),
                    ),
                  ),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.favorite, color: Colors.red),
                  title: const Text('Made for the community'),
                  subtitle: const Text('CivicLoop — report, transform, earn'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  static String _modeLabel(ThemeMode m) {
    switch (m) {
      case ThemeMode.light:
        return 'Light';
      case ThemeMode.dark:
        return 'Dark';
      case ThemeMode.system:
        return 'System';
    }
  }

  static void _testSounds(BuildContext context, SoundService s) async {
    await s.click();
    await Future.delayed(const Duration(milliseconds: 200));
    await s.success();
    await Future.delayed(const Duration(milliseconds: 200));
    await s.questComplete();
    await Future.delayed(const Duration(milliseconds: 200));
    await s.achievement();
    if (context.mounted) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Sound test complete')));
    }
  }

  static void _showDataDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Local Data'),
        content: const Text(
          'Points, XP, quest claims and activity counters are stored locally. Reports are kept in memory in this demo. Clearing resets activity for the current account but keeps the registered account and session.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () async {
              final state = context.read<AppState>();
              await context.read<DatabaseService>().clearAll();
              state.resetProgress();
              if (context.mounted) Navigator.pop(context);
              if (context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Account activity cleared')),
                );
              }
            },
            child: const Text('Clear All'),
          ),
        ],
      ),
    );
  }

  static Future<void> _launch(String url) async {
    try {
      await launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication);
    } catch (_) {}
  }
}
