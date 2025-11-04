
import 'package:flutter/material.dart';
import '../main.dart';

class SettingsPage extends StatefulWidget {
  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  final _nameCtrl = TextEditingController();
  final _passCtrl = TextEditingController();
  bool _obsc = true;

  @override
  void initState(){
    super.initState();
    _nameCtrl.text = AppState.userName;
  }

  void _save(){
    final newName = _nameCtrl.text.trim();
    final newPass = _passCtrl.text.trim();
    if(newName.isEmpty){
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Nama tidak boleh kosong')));
      return;
    }
    AppState.userName = newName;
    if(newPass.isNotEmpty) AppState.password = newPass;
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Perubahan disimpan')));
    Navigator.pop(context, true);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Pengaturan')),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(children: [
          Text('Ganti Nama & Password', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
          SizedBox(height: 12),
          TextField(controller: _nameCtrl, decoration: InputDecoration(labelText: 'Nama Lengkap', border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)))),
          SizedBox(height: 12),
          TextField(controller: _passCtrl, obscureText: _obsc, decoration: InputDecoration(labelText: 'Password Baru (kosongkan jika tidak ingin mengganti)', suffixIcon: IconButton(icon: Icon(_obsc? Icons.visibility_off: Icons.visibility), onPressed: () => setState(()=> _obsc = !_obsc)), border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)))),
          SizedBox(height: 14),
          SizedBox(width: double.infinity, child: ElevatedButton(onPressed: _save, child: Padding(padding: EdgeInsets.symmetric(vertical:12), child: Text('Simpan Perubahan')), style: ElevatedButton.styleFrom(shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)))))
        ]),
      ),
    );
  }
}
