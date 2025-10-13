import 'package:cloud_firestore/cloud_firestore.dart';
import 'enums.dart';

class Quote {
  Quote({
    required this.id,
    required this.jobId,
    required this.proId,
    required this.price,
    this.options = const [],
    this.message,
    this.status = QuoteStatus.submitted,
    this.createdAt,
  });
  final String id, jobId, proId;
  final num price;
  final List<String> options;
  final String? message;
  final QuoteStatus status;
  final Timestamp? createdAt;
  Map<String, dynamic> toMap() => {
    'jobId': jobId,
    'proId': proId,
    'price': price,
    'options': options,
    'message': message,
    'status': status.name,
    'createdAt': createdAt ?? FieldValue.serverTimestamp(),
  };
}
