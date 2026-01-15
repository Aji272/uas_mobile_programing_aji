import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
// Ini adalah baris penting agar HomeScreen tidak merah lagi:
import 'home_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController userController = TextEditingController();
  final TextEditingController passController = TextEditingController();

  void login(BuildContext context) async {
    // Validasi login sederhana sesuai kriteria UAS
    if (userController.text == "admin" && passController.text == "123") {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      await prefs.setBool('isLogin', true); // Session login lokal

      if (!mounted) return;
      Navigator.pushReplacement(
          context, MaterialPageRoute(builder: (context) => HomeScreen()));
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Login Gagal! Gunakan admin & 123")));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Login Aplikasi Wisata")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Sesuai kriteria UTS: Widget dasar TextField
            TextField(
                controller: userController,
                decoration: const InputDecoration(labelText: "Username")),
            TextField(
                controller: passController,
                decoration: const InputDecoration(labelText: "Password"),
                obscureText: true),
            const SizedBox(height: 20),
            // Sesuai kriteria UTS: Button
            ElevatedButton(
                onPressed: () => login(context), child: const Text("Login"))
          ],
        ),
      ),
    );
  }
}
