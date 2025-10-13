class AppUser {
  final String uid;
  final String email;
  final String? displayName;
  final String role; // 'admin' or 'user'

  AppUser({
    required this.uid,
    required this.email,
    required this.displayName,
    required this.role,
  });

  Map<String, dynamic> toMap() => {
    'uid': uid,
    'email': email,
    'displayName': displayName,
    'role': role,
  };

  factory AppUser.fromMap(Map<String, dynamic> map, String uid) {
    return AppUser(
      uid: uid,
      email: map['email'] as String? ?? '',
      displayName: map['displayName'] as String?,
      role: map['role'] as String? ?? 'user',
    );
  }
}
