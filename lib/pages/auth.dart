import 'package:app_test/pages/enter.dart';
import 'package:app_test/pages/welcome.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class Auth extends StatelessWidget {
  const Auth({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: StreamBuilder<User?>(
        stream: FirebaseAuth.instance.authStateChanges(),
        builder: (context, snapshot) {
            print("AUTH STATE: ${snapshot.connectionState}");
            print("USER: ${snapshot.data}");

          if (snapshot.hasData) {
            return Enter();
          } else {
            return Welcome();
          }
        },
      ),
    );
  }
}
