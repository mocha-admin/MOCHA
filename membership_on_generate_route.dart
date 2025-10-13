import 'package:flutter/material.dart';
import 'screens/map_store_page.dart';
import 'screens/paywall_page.dart';
import 'screens/subscribe_page.dart';
import 'screens/store_paywall_page.dart';
import 'screens/store_subscribe_page.dart';

Route<dynamic>? membershipOnGenerateRoute(RouteSettings settings) {
  switch (settings.name) {
    case '/map':
      return MaterialPageRoute(
        builder: (_) => const MapStorePage(),
        settings: settings,
      );
    case '/paywall':
      return MaterialPageRoute(
        builder: (_) => const PaywallPage(),
        settings: settings,
      );
    case '/subscribe':
      return MaterialPageRoute(
        builder: (_) => const SubscribePage(),
        settings: settings,
      );
    case '/store/paywall':
      return MaterialPageRoute(
        builder: (_) => const StorePaywallPage(),
        settings: settings,
      );
    case '/store/subscribe':
      return MaterialPageRoute(
        builder: (_) => const StoreSubscribePage(),
        settings: settings,
      );
  }
  return null; // 우리가 처리하지 않는 경로는 기존 라우팅에 위임
}
