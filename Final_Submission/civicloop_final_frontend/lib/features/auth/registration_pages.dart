import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/models/models.dart';
import '../../services/auth_service.dart';

/// Validated, non-skippable account registration.
class RegistrationPage extends StatefulWidget {
  const RegistrationPage({super.key});

  @override
  State<RegistrationPage> createState() => _RegistrationPageState();
}

class _RegistrationPageState extends State<RegistrationPage> {
  final _accountForm = GlobalKey<FormState>();
  final _locationForm = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _email = TextEditingController();
  final _password = TextEditingController();
  final _confirm = TextEditingController();
  final _bio = TextEditingController();
  final _city = TextEditingController();
  final _neighbourhood = TextEditingController();
  int _step = 0;
  bool _busy = false;
  bool _hidePassword = true;
  String? _error;
  UserCategory _category = UserCategory.citizen;
  static const _titles = [
    'Your details',
    'Your location',
    'Your role',
    'Review account'
  ];

  @override
  void dispose() {
    for (final c in [
      _name,
      _email,
      _password,
      _confirm,
      _bio,
      _city,
      _neighbourhood
    ]) {
      c.dispose();
    }
    super.dispose();
  }

  void _next() {
    if (_busy) return;
    if (_step == 0 && !(_accountForm.currentState?.validate() ?? false)) return;
    if (_step == 1 && !(_locationForm.currentState?.validate() ?? false))
      return;
    FocusScope.of(context).unfocus();
    setState(() {
      _error = null;
      _step++;
    });
  }

  Future<void> _finish() async {
    if (_busy) return;
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      await context.read<AuthService>().register(
            name: _name.text,
            email: _email.text,
            password: _password.text,
            city: _city.text,
            neighbourhood: _neighbourhood.text,
            category: _category,
            bio: _bio.text,
          );
      // Root application replaces the authentication navigator on success.
    } on AuthException catch (e) {
      if (mounted) setState(() => _error = e.message);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Widget _field(
    String id,
    TextEditingController controller,
    String label, {
    String? Function(String?)? validator,
    TextInputType? keyboard,
    bool secret = false,
    String? autofill,
  }) =>
      Padding(
        padding: const EdgeInsets.only(bottom: 14),
        child: TextFormField(
          key: ValueKey(id),
          controller: controller,
          enabled: !_busy,
          validator: validator,
          keyboardType: keyboard,
          obscureText: secret && _hidePassword,
          autofillHints: autofill == null ? null : [autofill],
          decoration: InputDecoration(
            labelText: label,
            suffixIcon: secret
                ? IconButton(
                    tooltip: _hidePassword ? 'Show password' : 'Hide password',
                    icon: Icon(_hidePassword
                        ? Icons.visibility
                        : Icons.visibility_off),
                    onPressed: () =>
                        setState(() => _hidePassword = !_hidePassword),
                  )
                : null,
          ),
        ),
      );

  Widget _account() => Form(
        key: _accountForm,
        child: AutofillGroup(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _field('register-name', _name, 'Full name',
                  autofill: AutofillHints.name,
                  validator: (v) => (v ?? '').trim().length < 2
                      ? 'Enter your full name.'
                      : null),
              _field('register-email', _email, 'Email address',
                  autofill: AutofillHints.email,
                  keyboard: TextInputType.emailAddress,
                  validator: (v) => AuthService.validEmail(v ?? '')
                      ? null
                      : 'Enter a valid email address.'),
              _field(
                  'register-password', _password, 'Password (8–128 characters)',
                  secret: true,
                  autofill: AutofillHints.newPassword,
                  validator: (v) =>
                      (v ?? '').length < 8 || (v ?? '').length > 128
                          ? 'Use 8–128 characters.'
                          : null),
              _field('register-confirm', _confirm, 'Confirm password',
                  secret: true,
                  validator: (v) =>
                      v != _password.text ? 'Passwords do not match.' : null),
              _field('register-bio', _bio, 'Bio (optional)'),
              const Text(
                  'This demo stores accounts locally on this device or browser. Use a unique demo password.'),
            ],
          ),
        ),
      );

  Widget _location() => Form(
        key: _locationForm,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _field('register-city', _city, 'City',
                validator: (v) =>
                    (v ?? '').trim().isEmpty ? 'Enter your city.' : null),
            _field('register-neighbourhood', _neighbourhood, 'Neighbourhood',
                validator: (v) => (v ?? '').trim().isEmpty
                    ? 'Enter your neighbourhood.'
                    : null),
          ],
        ),
      );

  Widget _role() => Column(
        children: [
          for (final category in UserCategory.values)
            RadioListTile<UserCategory>(
              title: Text(category.label),
              value: category,
              groupValue: _category,
              onChanged: (v) {
                if (v != null) setState(() => _category = v);
              },
            ),
        ],
      );

  Widget _review() => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Icon(Icons.eco_rounded, size: 64, color: Colors.green),
          ListTile(
              leading: const Icon(Icons.person),
              title: Text(_name.text.trim()),
              subtitle: Text(AuthService.normalizeEmail(_email.text))),
          ListTile(
              leading: const Icon(Icons.location_on),
              title: Text(_city.text.trim()),
              subtitle: Text(_neighbourhood.text.trim())),
          ListTile(
              leading: const Icon(Icons.badge), title: Text(_category.label)),
          const Text(
              'Confirm the details above to create your account and open the dashboard.'),
        ],
      );

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final body = switch (_step) {
      0 => _account(),
      1 => _location(),
      2 => _role(),
      _ => _review()
    };
    return Scaffold(
      appBar: AppBar(
          title: const Text('Create your account'),
          automaticallyImplyLeading: !_busy),
      body: SafeArea(
        child: Column(
          children: [
            LinearProgressIndicator(value: (_step + 1) / 4),
            Expanded(
              child: SingleChildScrollView(
                key: ValueKey(_step),
                padding: const EdgeInsets.all(24),
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 540),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Text('Step ${_step + 1} of 4',
                            style: theme.textTheme.labelLarge),
                        const SizedBox(height: 8),
                        Text(_titles[_step],
                            style: theme.textTheme.headlineSmall
                                ?.copyWith(fontWeight: FontWeight.bold)),
                        const SizedBox(height: 20),
                        body,
                        if (_error != null) ...[
                          const SizedBox(height: 12),
                          Text(_error!,
                              key: const ValueKey('register-error'),
                              style: TextStyle(color: theme.colorScheme.error)),
                        ],
                      ],
                    ),
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 540),
                  child: Row(
                    children: [
                      if (_step > 0)
                        TextButton(
                          key: const ValueKey('register-back'),
                          onPressed: _busy
                              ? null
                              : () => setState(() {
                                    _step--;
                                    _error = null;
                                  }),
                          child: const Text('Back'),
                        ),
                      const Spacer(),
                      if (_step < 3)
                        FilledButton(
                          key: const ValueKey('register-next'),
                          onPressed: _next,
                          child: const Text('Next'),
                        )
                      else
                        FilledButton(
                          key: const ValueKey('register-finish'),
                          onPressed: _busy ? null : _finish,
                          child: _busy
                              ? const SizedBox(
                                  width: 20,
                                  height: 20,
                                  child:
                                      CircularProgressIndicator(strokeWidth: 2))
                              : const Text('Create account'),
                        ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
