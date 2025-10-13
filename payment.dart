import 'package:cloud_firestore/cloud_firestore.dart';
import 'enums.dart';

class Payment {
  Payment({
    required this.id,
    required this.jobId,
    required this.payerId,
    required this.amount,
    required this.type,
    this.status = PaymentStatus.created,
    this.method,
    this.receiptUrl,
    this.createdAt,
  });
  final String id, jobId, payerId;
  final num amount;
  final PaymentType type;
  final PaymentStatus status;
  final String? method, receiptUrl;
  final Timestamp? createdAt;
  Map<String, dynamic> toMap() => {
    'jobId': jobId,
    'payerId': payerId,
    'amount': amount,
    'type': type.name,
    'status': status.name,
    'method': method,
    'receiptUrl': receiptUrl,
    'createdAt': createdAt ?? FieldValue.serverTimestamp(),
  };
}
