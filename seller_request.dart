class SellerRequest {
  final String id;
  final String uid;
  final String email;
  final String status; // pending/approved/rejected

  SellerRequest({
    required this.id,
    required this.uid,
    required this.email,
    required this.status,
  });

  Map<String, dynamic> toMap() => {
    'uid': uid,
    'email': email,
    'status': status,
  };

  factory SellerRequest.fromMap(Map<String, dynamic> map, String id) {
    return SellerRequest(
      id: id,
      uid: map['uid'] ?? '',
      email: map['email'] ?? '',
      status: map['status'] ?? 'pending',
    );
  }
}
