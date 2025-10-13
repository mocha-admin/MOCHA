import 'package:cloud_firestore/cloud_firestore.dart';
import 'enums.dart';

class Job {
  Job({
    required this.id,
    required this.userId,
    required this.category,
    required this.region,
    required this.title,
    this.description,
    this.budgetMin,
    this.budgetMax,
    this.wishDate,
    this.status = JobStatus.requested,
    this.createdAt,
  });
  final String id;
  final String userId;
  final String category;
  final String region;
  final String title;
  final String? description;
  final num? budgetMin;
  final num? budgetMax;
  final Timestamp? wishDate;
  final JobStatus status;
  final Timestamp? createdAt;
  Map<String, dynamic> toMap() => {
    'userId': userId,
    'category': category,
    'region': region,
    'title': title,
    'description': description,
    'budgetMin': budgetMin,
    'budgetMax': budgetMax,
    'wishDate': wishDate,
    'status': status.name,
    'createdAt': createdAt ?? FieldValue.serverTimestamp(),
  };
  static Job fromDoc(DocumentSnapshot<Map<String, dynamic>> d) {
    final m = d.data()!;
    return Job(
      id: d.id,
      userId: m['userId'],
      category: m['category'],
      region: m['region'],
      title: m['title'],
      description: m['description'],
      budgetMin: m['budgetMin'],
      budgetMax: m['budgetMax'],
      wishDate: m['wishDate'],
      status: JobStatus.values.firstWhere(
        (e) => e.name == (m['status'] ?? 'requested'),
        orElse: () => JobStatus.requested,
      ),
      createdAt: m['createdAt'],
    );
  }
}
