import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:monitorsampah/screens/auth_screen.dart';
import 'package:monitorsampah/screens/main_screen.dart';
import 'package:monitorsampah/screens/opening_screen.dart';

class Awokawok extends StatefulWidget {
  const Awokawok({super.key});

  @override
  State<Awokawok> createState() => _AwokawokState();
}

class _AwokawokState extends State<Awokawok> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: StreamBuilder<User?>(
          stream: FirebaseAuth.instance.authStateChanges(),
          builder: (context, snapshot) {
            if (snapshot.hasData) {
              return const MainScreen();
            } else {
              return OpeningScreen();
            }
          }),
    );
  }
}
