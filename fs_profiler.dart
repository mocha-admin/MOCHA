import 'dart:async';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';
import 'package:firebase_auth/firebase_auth.dart';

class FSProfiler {
  FSProfiler._();
  static final FSProfiler instance = FSProfiler._();
  final _db = FirebaseFirestore.instance;

  Stream<QuerySnapshot<T>> profiledSnapshots<T>(
    Query<T> q, {
    String tag = 'query',
  }) {
    final start = DateTime.now();
    var first = true;
    return q.snapshots().transform(
      StreamTransformer.fromHandlers(
        handleData: (data, sink) async {
          if (first) {
            first = false;
            final ms = DateTime.now().difference(start).inMilliseconds;
            try {
              await _db.collection('perf_metrics').add({
                'type': 'fs_query',
                'tag': tag,
                'count': data.size,
                'ms': ms,
                'uid': FirebaseAuth.instance.currentUser?.uid,
                'kIsWeb': kIsWeb,
                'ts': FieldValue.serverTimestamp(),
              });
            } catch (_) {}
          }
          sink.add(data);
        },
      ),
    );
  }
}
