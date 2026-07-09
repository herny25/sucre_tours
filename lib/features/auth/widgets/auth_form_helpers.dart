import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:google_sign_in/google_sign_in.dart';

import '../../../l10n/generated/app_localizations.dart';

/// Traduce códigos de FirebaseAuthException a mensajes localizados.
String authErrorMessage(BuildContext context, Object error) {
  final l10n = AppLocalizations.of(context);
  if (error is GoogleSignInException) return l10n.errGoogleCancelled;
  if (error is! FirebaseAuthException) return l10n.errGeneric;
  return switch (error.code) {
    'invalid-email' => l10n.errInvalidEmail,
    'user-not-found' ||
    'wrong-password' ||
    'invalid-credential' =>
      l10n.errWrongCredentials,
    'email-already-in-use' => l10n.errEmailInUse,
    'weak-password' => l10n.errWeakPassword,
    'network-request-failed' => l10n.errNetwork,
    'too-many-requests' => l10n.errTooManyRequests,
    _ => l10n.errGeneric,
  };
}

void showAuthError(BuildContext context, Object error) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(content: Text(authErrorMessage(context, error))),
  );
}

String? validateEmail(BuildContext context, String? value) {
  final l10n = AppLocalizations.of(context);
  if (value == null || value.trim().isEmpty) return l10n.fieldRequired;
  final re = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');
  if (!re.hasMatch(value.trim())) return l10n.errInvalidEmail;
  return null;
}

String? validatePassword(BuildContext context, String? value) {
  final l10n = AppLocalizations.of(context);
  if (value == null || value.isEmpty) return l10n.fieldRequired;
  if (value.length < 6) return l10n.errWeakPassword;
  return null;
}
