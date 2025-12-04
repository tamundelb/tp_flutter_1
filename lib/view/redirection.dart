import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:tp1/view/login.dart';
import 'package:tp1/view/home_page.dart';

class RedirectionPage extends StatelessWidget {
  const RedirectionPage({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, snapshot) {
        // En attente de vérification
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(
              child: CircularProgressIndicator(color: Color(0xFF1E88E5)),
            ),
          );
        }

        // Utilisateur connecté
        if (snapshot.hasData) {
          return const HomePage();
        }

        // Utilisateur non connecté
        return const LoginPage();
      },
    );
  }
}
