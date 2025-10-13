import 'package:flutter/material.dart';

import '../screens/common/splash_screen.dart';
import '../screens/common/home_screen.dart';
import '../features/admin/admin_home_page.dart';
import '../admin/notice/admin_notice_screen.dart';
import '../admin/inquiry/inquiry_list_page.dart';
import '../admin/admin_push_screen.dart';

final Map<String, WidgetBuilder> appRoutes = {
  '/admin': (context) => const AdminHomePage(),
  '/': (context) => const SplashScreen(),
  '/home': (context) => const HomeScreen(),
  '/admin/notice': (context) => const AdminNoticeScreen(),
  '/admin/inquiry': (context) => const InquiryListPage(),
  '/admin/push': (context) => const AdminPushScreen(),
  '/admin/home': (context) => const AdminHomePage(),
};
