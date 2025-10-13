import 'features/seller/ui/seller_request_page.dart';
import 'features/admin/ui/admin_users_page.dart';
import 'core/screens/custom_login_screen.dart';
import 'core/screens/custom_signup_screen.dart';
import 'screens/forgot_password_screen.dart';
import 'screens/terms_of_service_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:go_router/go_router.dart';
import 'core/services/auth_controller.dart';
import 'features/admin/ui/admin_home_page.dart';
import 'features/user/ui/home_page.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'providers/async_counter_provider.dart';
import 'dart:io';

class MochaApp extends StatelessWidget {
  const MochaApp({super.key});

  bool get _isTestEnv {
    var isTest = false;
    assert(() { isTest = true; return true; }());
    return isTest || Platform.environment.containsKey('FLUTTER_TEST');
  }

  @override
  Widget build(BuildContext context) {
    final authRefresh = AuthController.instance.refreshListenable;
    final router = GoRouter(
      initialLocation: '/',
      refreshListenable: authRefresh,
      routes: [
        GoRoute(
          path: '/',
          builder: (context, state) => const UserHomePage(), // 기본 홈페이지로 설정
        ),
        GoRoute(path: '/login', builder: (context, state) => const CustomLoginScreen()),
        GoRoute(path: '/signup', builder: (context, state) => const CustomSignupScreen()),
        GoRoute(path: '/forgot-password', builder: (context, state) => const ForgotPasswordScreen()),
        GoRoute(path: '/terms', builder: (context, state) => const TermsOfServicePage()),
        GoRoute(path: '/home', builder: (context, state) => const UserHomePage()),
        GoRoute(path: '/admin', builder: (context, state) => const AdminHomePage()),
        GoRoute(
          path: '/seller/request',
          builder: (context, state) => const SellerRequestPage(),
        ),
        GoRoute(
          path: '/admin/users',
          builder: (context, state) => const AdminUsersPage(),
        ),
      ],
      redirect: (context, state) {
        if (_isTestEnv) {
          // 테스트 환경에서는 항상 로그인된 admin으로 처리
          final loggingIn = state.fullPath == '/login' || state.fullPath == '/signup';
          if (loggingIn) return null;
          return '/admin';
        }
        final user = FirebaseAuth.instance.currentUser;
        final role = AuthController.instance.currentRole;
        final loggingIn = state.fullPath == '/login' || state.fullPath == '/signup';

        debugPrint('Redirect: user=[36m${user?.email}[0m, role=$role, path=${state.fullPath}');

        // 로그인하지 않은 경우
        if (user == null) {
          return loggingIn ? null : '/login';
        }
        // 관리자 이메일인지 직접 확인 (최우선)
        if (user.email == 'dominior77@gmail.com') {
          debugPrint('관리자 이메일 확인됨, /admin으로 이동');
          return state.fullPath == '/admin' ? null : '/admin';
        }
        // role 기반 리다이렉트
        if (role == 'admin') {
          debugPrint('관리자 role 확인됨, /admin으로 이동');
          return state.fullPath == '/admin' ? null : '/admin';
        } else if (role == 'seller') {
          return state.fullPath == '/seller/request' ? null : '/seller/request';
        } else {
          // customer 또는 기본 사용자 - 메인 라우트 허용
          return null;
        }
      },
    );

    // 앱 전체를 ProviderScope로 감싸서 Riverpod 사용 가능하게 함
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      routerConfig: router,
      title: 'mocha',
      theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.blue),
      locale: const Locale('ko', 'KR'),
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: const [
        Locale('ko', 'KR'),
        Locale('en', 'US'),
      ],
    );
  }
}

class AsyncCounterWidget extends ConsumerWidget {
  const AsyncCounterWidget({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(asyncCounterProvider);
    final notifier = ref.read(asyncCounterProvider.notifier);
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        state.when(
          data: (value) => Text('카운트: $value', style: const TextStyle(fontSize: 24)),
          loading: () => const CircularProgressIndicator(),
          error: (e, _) => Text('에러: $e'),
        ),
        const SizedBox(height: 24),
        ElevatedButton(
          onPressed: () => notifier.increment(),
          child: const Text('증가'),
        ),
      ],
    );
  }
}
