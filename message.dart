import 'package:cloud_firestore/cloud_firestore.dart';

class Message {
  Message({
    required this.id,
    required this.roomId,
    required this.senderId,
    required this.type,
    required this.payload,
    this.readBy = const [],
    this.createdAt,
  });
  final String id, roomId, senderId, type;
  final Map<String, dynamic> payload;
  final List<String> readBy;
  final Timestamp? createdAt;
  Map<String, dynamic> toMap() => {
    'roomId': roomId,
    'senderId': senderId,
    'type': type,
    'payload': payload,
    'readBy': readBy,
    'createdAt': createdAt ?? FieldValue.serverTimestamp(),
  };
}
