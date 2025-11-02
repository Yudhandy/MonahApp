import 'package:flutter/material.dart';

class SoftCurveClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    Path path = Path();
    path.lineTo(0, 0); // Mulai dari kiri atas
    path.lineTo(
        0, size.height - 40); // Menuruni garis vertikal sedikit lebih tinggi
    path.quadraticBezierTo(
      size.width / 2, // Titik kontrol di tengah untuk lengkungan halus
      size.height, // Titik akhir untuk lengkungan di bagian bawah
      size.width, // Titik akhir di kanan bawah
      size.height - 40, // Menurunkan sedikit di bagian bawah
    );
    path.lineTo(size.width, 0); // Garis horizontal atas
    path.close(); // Menutup path
    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) {
    return false;
  }
}
