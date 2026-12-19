import 'package:civiloop/app.dart';
import 'package:civiloop/core/models/models.dart';
import 'package:civiloop/core/app_state.dart';
import 'package:civiloop/features/auth/auth_pages.dart';
import 'package:civiloop/features/dashboard/dashboard_page.dart';
import 'package:civiloop/services/auth_service.dart';
import 'package:civiloop/services/database_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUpAll(() {
    SharedPreferences.setMockInitialValues({});
  });
  setUp(() async {
    await DatabaseService.instance.remove('auth_accounts_v1');
    await DatabaseService.instance.remove('auth_session_v1');
  });

  test('accounts, credentials, sessions and progress persist independently',
      () async {
    final auth = AuthService(passwordIterations: 32);
    await auth.restore();
    expect(auth.session, isNull);
    Future<void> register(String email) => auth.register(
          name: 'Test Citizen',
          email: email,
          password: 'DemoPass123!',
          city: 'Guntur',
          neighbourhood: 'Brodipet',
          category: UserCategory.citizen,
        );
    await register('First@example.com');
    expect(auth.session!.profile.email, 'first@example.com');
    final firstId = auth.session!.id;
    final firstDb = auth.session!.database;
    await firstDb.setJson('civic_progress', {'points': 25, 'xp': 5});
    final stored = await DatabaseService.instance.getString('auth_accounts_v1');
    expect(stored, isNot(contains('DemoPass123!')));
    expect(stored, contains('verifier'));
    await auth.logout();
    expect(auth.session, isNull);
    await expectLater(
        register('FIRST@EXAMPLE.COM'), throwsA(isA<AuthException>()));
    await expectLater(auth.login('first@example.com', 'wrongpass'),
        throwsA(isA<AuthException>()));
    expect(auth.session, isNull);
    await register('second@example.com');
    expect(auth.session!.points, 0);
    expect(auth.session!.id, isNot(firstId));
    await auth.session!.database.clearAll();
    await auth.logout();
    await auth.login(' FIRST@example.com ', 'DemoPass123!');
    expect(auth.session!.points, 25);
    final reopened = AuthService(passwordIterations: 32);
    await reopened.restore();
    expect(reopened.session!.id, firstId);
    expect(reopened.session!.points, 25);
    await reopened.updateProfile(
        reopened.session!.profile.copyWith(name: 'Updated Citizen'));
    await reopened.logout();
    await reopened.login('first@example.com', 'DemoPass123!');
    expect(reopened.session!.profile.name, 'Updated Citizen');
    await reopened.logout();
    final signedOut = AuthService(passwordIterations: 32);
    await signedOut.restore();
    expect(signedOut.session, isNull);
  });

  test(
      'default password derivation writes credentials and session to preferences',
      () async {
    final auth = AuthService();
    await auth.restore();
    await auth.register(
      name: 'Storage Tester',
      email: 'storage@example.com',
      password: 'UniqueDemoPass!',
      city: 'Guntur',
      neighbourhood: 'Brodipet',
      category: UserCategory.citizen,
    );
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getString('civicloop_auth_accounts_v1');
    expect(saved, isNotNull);
    expect(saved, contains('"iterations":120000'));
    expect(saved, isNot(contains('UniqueDemoPass!')));
    expect(prefs.getString('civicloop_auth_session_v1'), auth.session!.id);
    await auth.logout();
    expect(prefs.getString('civicloop_auth_session_v1'), isNull);
    await auth.login('storage@example.com', 'UniqueDemoPass!');
    expect(auth.session!.profile.name, 'Storage Tester');
    await auth.logout();
  });

  testWidgets(
      'registration and login UI validate, create, sign in and sign out',
      (tester) async {
    final auth = AuthService(passwordIterations: 32);
    await tester.binding.setSurfaceSize(const Size(360, 800));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    Finder findKey(String key) => find.byKey(ValueKey(key));
    Future<void> tap(String key) async {
      await tester.ensureVisible(findKey(key));
      await tester.tap(findKey(key));
      await tester.pumpAndSettle();
    }

    Future<void> enter(String key, String value) async {
      await tester.ensureVisible(findKey(key));
      await tester.enterText(findKey(key), value);
    }

    await tester.pumpWidget(CivicLoopApp(auth: auth));
    await tester.pumpAndSettle();
    expect(find.byType(LoginPage), findsOneWidget);
    await tap('open-register');
    await tap('register-next');
    expect(find.text('Enter your full name.'), findsOneWidget);
    await enter('register-name', 'Civic Tester');
    await enter('register-email', 'civic@example.com');
    await enter('register-password', 'TestPass123!');
    await enter('register-confirm', 'different');
    await tap('register-next');
    expect(find.text('Passwords do not match.'), findsOneWidget);
    await enter('register-confirm', 'TestPass123!');
    await tap('register-next');
    await tap('register-next');
    expect(find.text('Enter your city.'), findsOneWidget);
    await enter('register-city', 'Guntur');
    await enter('register-neighbourhood', 'Brodipet');
    await tap('register-next');
    await tap('register-next');
    await tap('register-finish');
    expect(find.byType(DashboardPage), findsOneWidget);
    expect(
        tester.element(find.byType(DashboardPage)).read<AppState>().user.email,
        'civic@example.com');
    Navigator.of(tester.element(find.byType(DashboardPage)))
        .pushNamed('/profile');
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Sign out'));
    await tester.pumpAndSettle();
    expect(find.byType(LoginPage), findsOneWidget);
    expect(find.byType(DashboardPage), findsNothing);
    await enter('login-email', 'civic@example.com');
    await enter('login-password', 'wrongpassword');
    await tap('login-submit');
    expect(findKey('login-error'), findsOneWidget);
    expect(find.byType(DashboardPage), findsNothing);
    await enter('login-password', 'TestPass123!');
    await tap('login-submit');
    expect(find.byType(DashboardPage), findsOneWidget);
    expect(auth.session!.profile.name, 'Civic Tester');
    expect(tester.takeException(), isNull);
  });
}
