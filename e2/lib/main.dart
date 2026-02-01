import 'package:flutter/material.dart';
import 'hasil_list.dart'; // Pastikan file ini sudah dibuat

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Aplikasi Input Data',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        // Sesuaikan warna ke ungu/purple seperti di gambar
        primarySwatch: Colors.deepPurple, 
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      // UBAH BAGIAN INI:
      home: const HasilList(), 
    );
  }
}