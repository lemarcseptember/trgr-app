import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:trgr_app/pages/home_page.dart';
import 'package:trgr_app/pages/login_page.dart';
import 'package:trgr_app/providers/user_provider.dart';

class MainPage extends StatelessWidget {
  const MainPage({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return Scaffold(body: Center(child: CircularProgressIndicator()));
        }

        if (!snapshot.hasData) {
          return LoginPage();
        }

        // User is signed in, now load Firestore data
        final userProvider = context.read<UserProvider>();

        return FutureBuilder(
          future: userProvider.loadUser(),
          builder: (context, userSnapshot) {
            if (userSnapshot.connectionState == ConnectionState.waiting) {
              return Scaffold(body: Center(child: CircularProgressIndicator()));
            }

            return HomePage();
          },
        );
      },
    );
  }
}
