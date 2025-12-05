// lib/screens/login_screen.dart (Kode Perbaikan)

import 'package:flutter/material.dart';
import '../services/db_helper.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final DatabaseHelper _dbHelper = DatabaseHelper();
  
  // Variabel state untuk menangani loading/stuck
  bool _isLoading = false; 

  void _login() async {
    // Cek dan set loading state
    if (_isLoading) return;
    setState(() {
      _isLoading = true;
    });

    final username = _usernameController.text;
    final password = _passwordController.text;

    // 1. VALIDASI FIELD KOSONG
    if (username.isEmpty || password.isEmpty) {
      setState(() {
        _isLoading = false;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Username dan Password harus diisi!')),
      );
      return;
    }

    // 2. TANGANI ERROR DENGAN TRY-CATCH
    try {
      final user = await _dbHelper.getUserByCredentials(username, password);

      if (user != null) {
        // Login Berhasil
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Login Berhasil!')),
        );
        // Navigasi ke halaman home
        Navigator.of(context).pushReplacementNamed('/home');
      } else {
        // Kredensial Salah
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Username atau Password salah!')),
        );
      }
    } catch (e) {
      // Menangkap error database (jika database belum siap atau query gagal)
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error Sistem: Gagal Akses Database.')),
      );
      print('Database Error during login: $e'); // Cetak error di console
    } finally {
      // Pastikan loading state selalu dimatikan setelah operasi selesai
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Login Aplikasi Pertanian')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            TextFormField(
              controller: _usernameController,
              decoration: const InputDecoration(labelText: 'Username'),
              enabled: !_isLoading, // Nonaktifkan saat loading
            ),
            TextFormField(
              controller: _passwordController,
              decoration: const InputDecoration(labelText: 'Password'),
              obscureText: true,
              enabled: !_isLoading, // Nonaktifkan saat loading
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _isLoading ? null : _login, // Jika loading, set onPressed ke null
              child: _isLoading
                  ? const SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(
                        color: Colors.white,
                        strokeWidth: 3,
                      ),
                    )
                  : const Text('Login'),
            ),
            TextButton(
              onPressed: _isLoading
                  ? null
                  : () {
                      Navigator.of(context).pushNamed('/register');
                    },
              child: const Text('Belum punya akun? Daftar di sini'),
            ),
          ],
        ),
      ),
    );
  }
}