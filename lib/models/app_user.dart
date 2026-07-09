import 'package:cloud_firestore/cloud_firestore.dart';

/// Documento `users/{uid}` de Firestore.
class AppUser {
  const AppUser({
    required this.uid,
    required this.email,
    required this.displayName,
    this.photoUrl,
    this.country,
    this.preferredLang = 'es',
    this.role = 'client',
    this.createdAt,
  });

  final String uid;
  final String email;
  final String displayName;
  final String? photoUrl;
  final String? country;
  final String preferredLang;
  final String role;
  final DateTime? createdAt;

  bool get isAdmin => role == 'admin';

  factory AppUser.fromDoc(DocumentSnapshot<Map<String, dynamic>> doc) {
    final d = doc.data() ?? const {};
    return AppUser(
      uid: doc.id,
      email: d['email'] as String? ?? '',
      displayName: d['displayName'] as String? ?? '',
      photoUrl: d['photoUrl'] as String?,
      country: d['country'] as String?,
      preferredLang: d['preferredLang'] as String? ?? 'es',
      role: d['role'] as String? ?? 'client',
      createdAt: (d['createdAt'] as Timestamp?)?.toDate(),
    );
  }
}
