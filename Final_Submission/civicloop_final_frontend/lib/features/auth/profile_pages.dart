import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/app_state.dart';
import '../../core/theme.dart';
import '../../shared/widgets.dart';
import '../../services/auth_service.dart';

/// The profile screen and the leaderboard it links to.
class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  final _name = TextEditingController();
  final _bio = TextEditingController();
  bool _busy = false;

  @override
  void dispose() {
    _name.dispose();
    _bio.dispose();
    super.dispose();
  }

  void _message(String s) {
    if (mounted)
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(s)));
  }

  Future<void> _signOut() async {
    if (_busy) return;
    setState(() => _busy = true);
    try {
      await context.read<AuthService>().logout();
    } on AuthException catch (e) {
      _message(e.message);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _saveProfile(AppState state) async {
    if (_busy) return;
    if (_name.text.trim().length < 2) {
      _message('Enter your name.');
      return;
    }
    final changed =
        state.user.copyWith(name: _name.text.trim(), bio: _bio.text.trim());
    setState(() => _busy = true);
    try {
      await context.read<AuthService>().updateProfile(changed);
      if (mounted) {
        state.setUser(changed);
        _message('Profile saved.');
      }
    } on AuthException catch (e) {
      _message(e.message);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      _name.text = context.read<AppState>().user.name;
      _bio.text = context.read<AppState>().user.bio;
    });
  }

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    final u = state.user;
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            tooltip: 'Sign out',
            onPressed: _busy ? null : _signOut,
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Center(
            child: CircleAvatar(
              radius: 42,
              backgroundColor: AppTheme.primary,
              child: Text(
                u.initial,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 38,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          const SizedBox(height: 10),
          Center(
            child: Text(
              u.name,
              style: theme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          Center(
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.location_on, size: 15, color: Colors.grey.shade500),
                const SizedBox(width: 4),
                Flexible(
                    child: Text(
                  '${u.neighbourhood}, ${u.city}',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.grey.shade600, fontSize: 13),
                )),
              ],
            ),
          ),
          const SizedBox(height: 6),
          Center(child: Text(u.email)),
          Center(
            child: Text(
              u.category.label,
              style: TextStyle(color: Colors.grey.shade500, fontSize: 13),
            ),
          ),
          const SizedBox(height: 18),
          Row(
            children: [
              Expanded(
                child: _Stat(label: 'Civic points', value: '${u.points}'),
              ),
              Expanded(
                child: _Stat(label: 'Leaderboard rank', value: '#${u.rank}'),
              ),
            ],
          ),
          const SizedBox(height: 12),
          SectionHeader(title: 'Badges & achievements'),
          if (u.badges.isEmpty)
            const Padding(
                padding: EdgeInsets.all(12),
                child: Text('Earn badges by taking civic action.'))
          else
            GridView(
              gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                maxCrossAxisExtent: 120,
                mainAxisExtent: 110,
                mainAxisSpacing: 10,
                crossAxisSpacing: 10,
              ),
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              children: [for (final b in u.badges) BadgeTile(badge: b)],
            ),
          const SizedBox(height: 16),
          SectionHeader(title: 'Edit profile'),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  TextField(
                    controller: _name,
                    decoration: const InputDecoration(
                      labelText: 'Display name',
                    ),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: _bio,
                    decoration: const InputDecoration(labelText: 'Bio'),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () =>
                              Navigator.of(context).pushNamed('/leaderboard'),
                          child: const Text('View leaderboard'),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: ElevatedButton(
                          onPressed: _busy ? null : () => _saveProfile(state),
                          child: const Text('Save'),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }

  Widget _Stat({required String label, required String value}) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          children: [
            Text(
              value,
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            Text(
              label,
              style: TextStyle(color: Colors.grey.shade600, fontSize: 12),
            ),
          ],
        ),
      ),
    );
  }
}

/// Individual leaderboard.
class LeaderboardPage extends StatelessWidget {
  const LeaderboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    final rows = state.leaderboard;
    return Scaffold(
      appBar: AppBar(title: const Text('Neighbourhood leaderboard')),
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: rows.length,
        itemBuilder: (context, i) {
          final r = rows[i];
          final me = r.points == state.user.points && r.name == state.user.name;
          return Card(
            child: ListTile(
              leading: CircleAvatar(
                radius: 18,
                backgroundColor:
                    i == 0 ? Colors.amber : AppTheme.primary.withOpacity(0.15),
                child: Text(
                  '${r.rank}',
                  style: TextStyle(
                    color: i == 0 ? Colors.white : AppTheme.primary,
                  ),
                ),
              ),
              title: Row(
                children: [
                  Flexible(
                    child: Text(
                      r.name,
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                  ),
                  if (me)
                    const Padding(
                      padding: EdgeInsets.only(left: 6),
                      child: Text(
                        'You',
                        style: TextStyle(
                          fontSize: 11,
                          color: AppTheme.accent,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                ],
              ),
              subtitle: Text(r.neighbourhood),
              trailing: Text(
                '${r.points}',
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  color: AppTheme.accent,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
