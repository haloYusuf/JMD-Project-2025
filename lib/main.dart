import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tugas_sertifikasi/src/providers/mahasiswa_provider.dart';
import 'package:tugas_sertifikasi/src/views/splash_screen.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => MahasiswaProvider(),
      child: MaterialApp(
        title: 'Tugas Sertifikasi',
        home: const SplashScreen(),
      ),
    );
  }
}
