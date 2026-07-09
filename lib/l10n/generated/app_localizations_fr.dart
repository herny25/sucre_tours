// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appTitle => 'Sucre Tours';

  @override
  String get navTours => 'Circuits';

  @override
  String get navExperiences => 'Expériences';

  @override
  String get navChat => 'Chat';

  @override
  String get navProfile => 'Profil';

  @override
  String get language => 'Langue';

  @override
  String get languageSpanish => 'Espagnol';

  @override
  String get languageFrench => 'Français';

  @override
  String get languageEnglish => 'Anglais';

  @override
  String get welcomeTitle => 'Bienvenue à Sucre';

  @override
  String get welcomeSubtitle =>
      'Découvrez la Ville Blanche avec un guide local';

  @override
  String get comingSoon => 'Bientôt disponible';

  @override
  String get login => 'Se connecter';

  @override
  String get register => 'Créer un compte';

  @override
  String get forgotPassword => 'Mot de passe oublié ?';

  @override
  String get email => 'Adresse e-mail';

  @override
  String get password => 'Mot de passe';

  @override
  String get confirmPassword => 'Confirmer le mot de passe';

  @override
  String get name => 'Nom';

  @override
  String get country => 'Pays';

  @override
  String get signInWithGoogle => 'Continuer avec Google';

  @override
  String get orDivider => 'ou';

  @override
  String get noAccountRegister => 'Pas de compte ? Inscrivez-vous';

  @override
  String get haveAccountLogin => 'Déjà un compte ? Connectez-vous';

  @override
  String get sendResetLink => 'Envoyer le lien de récupération';

  @override
  String get resetLinkSent =>
      'Nous vous avons envoyé un e-mail pour réinitialiser votre mot de passe';

  @override
  String get verificationEmailSent =>
      'Nous vous avons envoyé un e-mail de vérification';

  @override
  String get myProfile => 'Mon profil';

  @override
  String get save => 'Enregistrer';

  @override
  String get saved => 'Modifications enregistrées';

  @override
  String get signOut => 'Se déconnecter';

  @override
  String get changePhoto => 'Changer la photo';

  @override
  String get fieldRequired => 'Ce champ est obligatoire';

  @override
  String get errInvalidEmail => 'L\'adresse e-mail n\'est pas valide';

  @override
  String get errWrongCredentials => 'E-mail ou mot de passe incorrect';

  @override
  String get errEmailInUse => 'Un compte existe déjà avec cet e-mail';

  @override
  String get errWeakPassword =>
      'Le mot de passe doit contenir au moins 6 caractères';

  @override
  String get errPasswordMismatch => 'Les mots de passe ne correspondent pas';

  @override
  String get errNetwork => 'Pas de connexion. Vérifiez votre internet';

  @override
  String get errTooManyRequests =>
      'Trop de tentatives. Attendez quelques minutes';

  @override
  String get errGoogleCancelled => 'Connexion Google annulée';

  @override
  String get errGeneric => 'Une erreur est survenue. Réessayez';
}
