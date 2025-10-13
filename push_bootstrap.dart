import 'package:flutter/widgets.dart';
import 'push_service.dart';

/// Single place to initialize push service at app bootstrap.
Future<void> bootstrapPush(BuildContext context) async {
  await PushService.instance.init(context: context);
}
