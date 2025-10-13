import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';

void safeGo(BuildContext context, String path) {
  try {
    context.go(path);
  } catch (e, s) {
    if (!kReleaseMode) {
      debugPrint('[ROUTE_GUARD] Navigation failed for "$path": $e');
      debugPrintStack(stackTrace: s);
    }
  }
}
