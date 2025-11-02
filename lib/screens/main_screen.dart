import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:monitorsampah/screens/opening_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  void signUserOut(BuildContext context) {
    FirebaseAuth.instance.signOut();
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const OpeningScreen()),
    );
  }

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  final DatabaseReference _sampahOrganikRef =
      FirebaseDatabase.instance.ref("sampahOrganik/ketinggian");
  final DatabaseReference _sampahAnorganikRef =
      FirebaseDatabase.instance.ref("sampahAnorganik/ketinggian");

  final double _maksimumKetinggian = 38; // Maksimum ketinggian dalam cm

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Selamat Datang di Monah"),
        actions: [
          IconButton(
            onPressed: () => widget.signUserOut(context),
            icon: const Icon(Icons.logout),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // StreamBuilder untuk data sampah organik
            Flexible(
              child: StreamBuilder(
                stream: _sampahOrganikRef.onValue,
                builder: (context, AsyncSnapshot<DatabaseEvent> snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(child: CircularProgressIndicator());
                  } else if (snapshot.hasError) {
                    return Center(child: Text("Error: ${snapshot.error}"));
                  } else if (!snapshot.hasData ||
                      snapshot.data!.snapshot.value == null) {
                    return const Center(
                        child:
                            Text("Data tidak tersedia untuk Sampah Organik"));
                  } else {
                    // Mengambil nilai dari database
                    final ketinggianOrganik = double.tryParse(
                            snapshot.data!.snapshot.value.toString()) ??
                        0;
                    // Menghitung persentase dengan logika terbalik
                    final persentaseOrganik =
                        100 - ((ketinggianOrganik / _maksimumKetinggian) * 100);
                    return Text(
                      "Ketinggian Sampah Organik: ${persentaseOrganik.toStringAsFixed(2)}%",
                      style: const TextStyle(fontSize: 20),
                    );
                  }
                },
              ),
            ),
            const SizedBox(height: 20),
            // StreamBuilder untuk data sampah anorganik
            Flexible(
              child: StreamBuilder(
                stream: _sampahAnorganikRef.onValue,
                builder: (context, AsyncSnapshot<DatabaseEvent> snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(child: CircularProgressIndicator());
                  } else if (snapshot.hasError) {
                    return Center(child: Text("Error: ${snapshot.error}"));
                  } else if (!snapshot.hasData ||
                      snapshot.data!.snapshot.value == null) {
                    return const Center(
                        child:
                            Text("Data tidak tersedia untuk Sampah Anorganik"));
                  } else {
                    // Mengambil nilai dari database
                    final ketinggianAnorganik = double.tryParse(
                            snapshot.data!.snapshot.value.toString()) ??
                        0;
                    // Menghitung persentase dengan logika terbalik
                    final persentaseAnorganik = 100 -
                        ((ketinggianAnorganik / _maksimumKetinggian) * 100);
                    return Text(
                      "Ketinggian Sampah Anorganik: ${persentaseAnorganik.toStringAsFixed(2)}%",
                      style: const TextStyle(fontSize: 20),
                    );
                  }
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
