
import 'package:flutter/material.dart';
import '../main.dart';

class LoginPage extends StatefulWidget {
  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _userCtrl = TextEditingController(text: 'admin');
  final _passCtrl = TextEditingController(text: '');
  bool _obsc = true;
  String _error = '';

  void _login() {
    final u = _userCtrl.text.trim();
    final p = _passCtrl.text.trim();
    if (u.isEmpty || p.isEmpty) {
      setState(() => _error = 'Isi username dan password');
      return;
    }
    if (u == 'admin' && p == AppState.password) {
      Navigator.pushReplacementNamed(context, '/dashboard');
    } else {
      setState(() => _error = 'Username atau password salah (admin / 1234)');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 20, vertical: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 12),
              Text('Selamat Datang', style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold, color: Colors.white)),
              SizedBox(height: 6),
              Text('Aplikasi NeoDash - Tema Hitam Elegan', style: TextStyle(color: Colors.white70)),
              SizedBox(height: 18),
              Center(child: Image.asset('assets/banner_dark.png', height: 150)),
              SizedBox(height: 18),
              Card(
                color: Color(0xFF0F1720),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                child: Padding(
                  padding: EdgeInsets.all(12),
                  child: Column(
                    children: [
                      TextField(
                        controller: _userCtrl,
                        decoration: InputDecoration(
                          prefixIcon: Icon(Icons.person, color: Colors.white70),
                          hintText: 'Username',
                          hintStyle: TextStyle(color: Colors.white38),
                          border: InputBorder.none,
                        ),
                        style: TextStyle(color: Colors.white),
                      ),
                      Divider(color: Colors.white12),
                      TextField(
                        controller: _passCtrl,
                        obscureText: _obsc,
                        decoration: InputDecoration(
                          prefixIcon: Icon(Icons.lock, color: Colors.white70),
                          hintText: 'Password',
                          hintStyle: TextStyle(color: Colors.white38),
                          suffixIcon: IconButton(
                            icon: Icon(_obsc ? Icons.visibility_off : Icons.visibility, color: Colors.white70),
                            onPressed: () => setState(() => _obsc = !_obsc),
                          ),
                          border: InputBorder.none,
                        ),
                        style: TextStyle(color: Colors.white),
                      ),
                      SizedBox(height: 12),
                      if (_error.isNotEmpty)
                        Text(_error, style: TextStyle(color: Colors.redAccent)),
                      SizedBox(height: 8),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: _login,
                          child: Padding(padding: EdgeInsets.symmetric(vertical: 12), child: Text('Login')),
                          style: ElevatedButton.styleFrom(shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10))),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Expanded(child: Container()),
              Center(child: Text('Gunakan: admin / 1234', style: TextStyle(color: Colors.white38))),
              SizedBox(height: 8),
            ],
          ),
        ),
      ),
    );
  }
}
