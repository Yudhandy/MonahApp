import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:monitorsampah/screens/awokawok.dart';
import 'package:monitorsampah/screens/opening_screen.dart';
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
    //   FirebaseOptions(
    // apiKey: "AIzaSyCc5HUlBjeFirVVTGj1qw_dxOYxXS6Zg0A",
    // appId: "1:238981756498:android:369ed7235dfb2070f4918b",
    // messagingSenderId: "238981756498",
    // projectId: "monitor-sampah-734f6",
    // authDomain: "monitor-sampah-734f6.firebaseapp.com",
    // databaseURL:
    //     "https://monitor-sampah-734f6-default-rtdb.asia-southeast1.firebasedatabase.app",
    // storageBucket: "monitor-sampah-734f6.firebasestorage.app",
    // )
  );
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Monitor Sampah',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.light(),
      home: Awokawok(),
    );
  }
}
