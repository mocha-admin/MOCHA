import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'custom_login_screen.dart';
import 'custom_signup_screen.dart';
import '../../app.dart';

class AuthWrapper extends StatelessWidget {
  const AuthWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, snapshot) {
        // 연결 상태 확인
        if (snapshot.connectionState == ConnectionState.waiting) {            return const MaterialApp(
              debugShowCheckedModeBanner: false,
              home: Scaffold(
                body: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      CircularProgressIndicator(
                        color: Color(0xFF8B4513),
                      ),
                      SizedBox(height: 16),
                      Text(
                        'Mocha 로딩 중...',
                        style: TextStyle(
                          fontSize: 16,
                          color: Color(0xFF8B4513),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
        }

        // 사용자 로그인 상태에 따른 화면 분기
        if (snapshot.hasData && snapshot.data != null) {
          // 로그인된 상태 - 메인 앱으로 이동
          return const MochaApp();
        } else {
          // 로그인되지 않은 상태 - 로그인 화면과 라우팅 제공
          return MaterialApp(
            debugShowCheckedModeBanner: false,
            title: 'Mocha',
            theme: ThemeData(
              useMaterial3: true,
              colorSchemeSeed: const Color(0xFF8B4513),
            ),
            home: const CustomLoginScreen(),
            routes: {
              '/signup': (context) => const CustomSignupScreen(),
            },
          );
        }
      },
    );
  }
}
