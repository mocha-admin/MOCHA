// Created by ruya: ensure role document on first login
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class RoleInitializer {
  static const String adminEmail = 'domior77@gmail.com';

  static Future<void> ensureUserRoleDocument() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return;
    final uid = user.uid;
    final doc = FirebaseFirestore.instance.collection('users').doc(uid);
    final snap = await doc.get();
    final role = (user.email == adminEmail) ? 'admin' : 'user';
    if (!snap.exists) {
      await doc.set({
        'uid': uid,
        'email': user.email,
        'role': role,
        'createdAt': FieldValue.serverTimestamp(),
      }, SetOptions(merge: true));
    } else {
      // keep existing role but ensure basic fields
      await doc.set({'uid': uid, 'email': user.email}, SetOptions(merge: true));
    }
  }
}
