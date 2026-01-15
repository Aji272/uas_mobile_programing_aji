import 'package:flutter/material.dart';
// Pastikan folder 'screens' sudah dibuat di dalam folder 'lib'
// dan file 'login_screen.dart' ada di dalamnya.
import 'screens/login_screen.dart';

void main() {
  runApp(const UasWisataApp());
}

class UasWisataApp extends StatelessWidget {
  const UasWisataApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Aplikasi Wisata UAS',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        // primarySwatch menggunakan ColorScheme di versi terbaru
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        // Perbaikan: gunakan useMaterial3 untuk versi Flutter terbaru
        useMaterial3: true,
      ),
      // Menjalankan halaman Login sebagai tampilan awal
      home: const LoginScreen(),
    );
  }
}
