// lib/main.dart

import 'package:flutter/material.dart';
import 'screens/login_screen.dart';
import 'screens/register_screen.dart'; // Pastikan ini diimpor
import 'screens/home_screen.dart';
import 'services/db_helper.dart'; // Impor DatabaseHelper

void main() async {
  // Wajib ditambahkan untuk inisialisasi Flutter Engine
  WidgetsFlutterBinding.ensureInitialized(); 
  
  // Pastikan database siap sebelum menjalankan aplikasi
  await DatabaseHelper().database; 

  runApp(const PertanianApp());
}

class PertanianApp extends StatelessWidget {
  const PertanianApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Aplikasi Pertanian',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.green, // Tema warna hijau
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      initialRoute: '/login', // Mulai dari halaman login
      routes: {
        '/login': (context) => const LoginScreen(),
        '/register': (context) => const RegisterScreen(), // Anda akan membuat ini
        '/home': (context) => const HomeScreen(),
      },
    );
  }
}