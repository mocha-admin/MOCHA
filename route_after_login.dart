// Created by ruya: route user after login based on email
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

class PostLoginRouter {
  static const String adminEmail = 'domior77@gmail.com';

  static Future<void> go(BuildContext context) async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return;
    if (user.email == adminEmail) {
      Navigator.of(context).pushNamedAndRemoveUntil('/admin', (route) => false);
    } else {
      Navigator.of(context).pushNamedAndRemoveUntil('/home', (route) => false);
    }
  }
}
