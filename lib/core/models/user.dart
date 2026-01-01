// lib/core/models/user.dart

// Hive TypeId 0 for AppUser
class AppUser {
  static const int hiveTypeId = 0;

  final String uid;
  final String email;
  final String? displayName;
  final DateTime? createdAt;

  AppUser({
    required this.uid,
    required this.email,
    this.displayName,
    this.createdAt,
  });

  factory AppUser.fromJson(Map<String, dynamic> json) {
    return AppUser(
      uid: json['uid'] ?? '',
      email: json['email'] ?? '',
      displayName: json['displayName'],
      createdAt: json['createdAt'] != null
          ? DateTime.parse(json['createdAt'])
          : null,
    );
  }

  Map<String, dynamic> toJson() => {
    'uid': uid,
    'email': email,
    'displayName': displayName,
    'createdAt': createdAt?.toIso8601String(),
  };
}
