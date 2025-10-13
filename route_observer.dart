import 'package:flutter/widgets.dart';
import 'perf_tracker.dart';

class AppRouteObserver extends RouteObserver<PageRoute<dynamic>> {
  void _start(Route<dynamic> route) {
    final name = route.settings.name ?? route.runtimeType.toString();
    PerfTracker.instance.startScreen(name);
  }

  @override
  void didPush(Route route, Route? previousRoute) {
    if (route is PageRoute) _start(route);
    super.didPush(route, previousRoute);
  }

  @override
  void didReplace({Route? newRoute, Route? oldRoute}) {
    if (newRoute is PageRoute) _start(newRoute);
    super.didReplace(newRoute: newRoute, oldRoute: oldRoute);
  }

  @override
  void didPop(Route route, Route? previousRoute) {
    PerfTracker.instance.endScreen();
    if (previousRoute is PageRoute) _start(previousRoute);
    super.didPop(route, previousRoute);
  }
}
