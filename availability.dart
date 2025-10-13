import 'package:cloud_firestore/cloud_firestore.dart';

class AvailabilitySlot {
  AvailabilitySlot({
    required this.id,
    required this.from,
    required this.to,
    this.repeat,
    this.memo,
  });
  final String id;
  final Timestamp from, to;
  final String? repeat, memo;
  Map<String, dynamic> toMap() => {
    'from': from,
    'to': to,
    'repeat': repeat,
    'memo': memo,
    'createdAt': FieldValue.serverTimestamp(),
  };
}
