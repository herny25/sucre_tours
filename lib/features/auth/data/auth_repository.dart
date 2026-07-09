import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';

import '../../../models/app_user.dart';

/// Client ID web del proyecto (google-services.json, client_type 3).
/// Necesario para que Google Sign-In devuelva un idToken válido para Firebase.
const _webClientId =
    '230788948705-cj9596eq0tqqpvh6u0jgodjpekgqb1na.apps.googleusercontent.com';

class AuthRepository {
  AuthRepository(this._auth, this._db);

  final FirebaseAuth _auth;
  final FirebaseFirestore _db;
  static bool _googleReady = false;

  User? get currentUser => _auth.currentUser;

  Stream<User?> authStateChanges() => _auth.authStateChanges();

  CollectionReference<Map<String, dynamic>> get _users =>
      _db.collection('users');

  Stream<AppUser?> watchUser(String uid) =>
      _users.doc(uid).snapshots().map((s) => s.exists ? AppUser.fromDoc(s) : null);

  Future<UserCredential> signInWithEmail({
    required String email,
    required String password,
  }) async {
    final cred = await _auth.signInWithEmailAndPassword(
      email: email,
      password: password,
    );
    await _ensureUserDoc(cred.user!);
    return cred;
  }

  Future<UserCredential> registerWithEmail({
    required String name,
    required String email,
    required String password,
    required String preferredLang,
  }) async {
    final cred = await _auth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );
    await cred.user!.updateDisplayName(name);
    await _ensureUserDoc(cred.user!,
        displayName: name, preferredLang: preferredLang);
    cred.user!.sendEmailVerification();
    return cred;
  }

  Future<UserCredential> signInWithGoogle({required String preferredLang}) async {
    final google = GoogleSignIn.instance;
    if (!_googleReady) {
      await google.initialize(serverClientId: _webClientId);
      _googleReady = true;
    }
    final account = await google.authenticate();
    final credential = GoogleAuthProvider.credential(
      idToken: account.authentication.idToken,
    );
    final cred = await _auth.signInWithCredential(credential);
    await _ensureUserDoc(cred.user!, preferredLang: preferredLang);
    return cred;
  }

  Future<void> sendPasswordReset(String email) =>
      _auth.sendPasswordResetEmail(email: email);

  Future<void> signOut() async {
    if (_googleReady) await GoogleSignIn.instance.signOut();
    await _auth.signOut();
  }

  Future<void> updateProfile(
    String uid, {
    String? displayName,
    String? country,
    String? preferredLang,
    String? photoUrl,
  }) async {
    await _users.doc(uid).update({
      'displayName': ?displayName,
      'country': ?country,
      'preferredLang': ?preferredLang,
      'photoUrl': ?photoUrl,
    });
    if (displayName != null) {
      await _auth.currentUser?.updateDisplayName(displayName);
    }
  }

  /// Crea `users/{uid}` en el primer inicio de sesión; nunca pisa `role`.
  Future<void> _ensureUserDoc(
    User user, {
    String? displayName,
    String? preferredLang,
  }) async {
    final ref = _users.doc(user.uid);
    if ((await ref.get()).exists) return;
    await ref.set({
      'email': user.email,
      'displayName': displayName ?? user.displayName ?? '',
      'photoUrl': user.photoURL,
      'country': null,
      'preferredLang': preferredLang ?? 'es',
      'role': 'client',
      'createdAt': FieldValue.serverTimestamp(),
    });
  }
}
