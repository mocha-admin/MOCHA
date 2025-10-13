import 'package:cloud_firestore/cloud_firestore.dart';

class Review {
  Review({
    required this.id,
    required this.jobId,
    required this.proId,
    required this.userId,
    required this.rating,
    this.text,
    this.photos = const [],
    this.createdAt,
  });
  final String id, jobId, proId, userId;
  final int rating;
  final String? text;
  final List<String> photos;
  final Timestamp? createdAt;
  Map<String, dynamic> toMap() => {
    'jobId': jobId,
    'proId': proId,
    'userId': userId,
    'rating': rating,
    'text': text,
    'photos': photos,
    'createdAt': createdAt ?? FieldValue.serverTimestamp(),
  };
}
