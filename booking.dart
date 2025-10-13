import 'package:cloud_firestore/cloud_firestore.dart';
import 'enums.dart';

class Booking {
  Booking({
    required this.id,
    required this.jobId,
    required this.proId,
    required this.userId,
    required this.when,
    this.status = BookingStatus.pending,
    this.createdAt,
  });
  final String id, jobId, proId, userId;
  final Timestamp when;
  final BookingStatus status;
  final Timestamp? createdAt;
  Map<String, dynamic> toMap() => {
    'jobId': jobId,
    'proId': proId,
    'userId': userId,
    'when': when,
    'status': status.name,
    'createdAt': createdAt ?? FieldValue.serverTimestamp(),
  };
}
