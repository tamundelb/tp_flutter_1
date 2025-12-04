import 'package:firebase_auth/firebase_auth.dart';

class AuthController {
  final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;

  // Obtenir l'utilisateur actuel
  User? get currentUser => _firebaseAuth.currentUser;

  // Stream pour écouter les changements d'authentification
  Stream<User?> get authStateChanges => _firebaseAuth.authStateChanges();

  // Connexion avec email et mot de passe
  Future<String?> loginWithEmailAndPassword({
    required String email,
    required String password,
  }) async {
    try {
      await _firebaseAuth.signInWithEmailAndPassword(
        email: email.trim(),
        password: password,
      );
      return null; // Succès
    } on FirebaseAuthException catch (e) {
      return _handleAuthException(e);
    }
  }

  // Enregistrement avec email et mot de passe
  Future<String?> registerWithEmailAndPassword({
    required String email,
    required String password,
    required String confirmPassword,
  }) async {
    try {
      // Vérifier que les mots de passe correspondent
      if (password != confirmPassword) {
        return 'Les mots de passe ne correspondent pas';
      }

      // Vérifier la longueur du mot de passe
      if (password.length < 6) {
        return 'Le mot de passe doit contenir au moins 6 caractères';
      }

      await _firebaseAuth.createUserWithEmailAndPassword(
        email: email.trim(),
        password: password,
      );
      return null; // Succès
    } on FirebaseAuthException catch (e) {
      return _handleAuthException(e);
    }
  }

  // Déconnexion
  Future<void> logout() async {
    try {
      await _firebaseAuth.signOut();
    } catch (e) {
      rethrow;
    }
  }

  // Gestion des exceptions Firebase
  String _handleAuthException(FirebaseAuthException e) {
    switch (e.code) {
      case 'user-not-found':
        return 'Aucun utilisateur trouvé avec cet email';
      case 'wrong-password':
        return 'Mot de passe incorrect';
      case 'invalid-email':
        return 'Email invalide';
      case 'user-disabled':
        return 'Cet utilisateur a été désactivé';
      case 'email-already-in-use':
        return 'Un compte avec cet email existe déjà';
      case 'operation-not-allowed':
        return 'Opération non autorisée';
      case 'weak-password':
        return 'Le mot de passe est trop faible';
      default:
        return 'Une erreur s\'est produite: ${e.message}';
    }
  }

  // Vérifier si l'utilisateur est connecté
  bool get isUserLoggedIn => _firebaseAuth.currentUser != null;

  // Envoyer un email de réinitialisation de mot de passe
  Future<String?> resetPassword(String email) async {
    try {
      await _firebaseAuth.sendPasswordResetEmail(email: email.trim());
      return null; // Succès
    } on FirebaseAuthException catch (e) {
      return _handleAuthException(e);
    }
  }
}
