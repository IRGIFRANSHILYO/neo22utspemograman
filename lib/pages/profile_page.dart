
import 'package:flutter/material.dart';
import '../main.dart';

class ProfilePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final name = AppState.userName;
    final nim = AppState.nim;
    final email = AppState.email;
    final prodi = 'Informatika';
    final semester = '5';

    return Scaffold(
      appBar: AppBar(title: Text('Profil')),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(children: [
          Card(
            color: Color(0xFF0D151A),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
            child: Padding(
              padding: EdgeInsets.symmetric(vertical:20, horizontal:16),
              child: Row(children: [
                ClipOval(child: Image.asset('assets/avatar_dark.png', width: 86, height: 86, fit: BoxFit.cover)),
                SizedBox(width: 16),
                Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(name, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  SizedBox(height: 6),
                  Text('NIM: ' + nim),
                  SizedBox(height: 4),
                  Text(email, style: TextStyle(color: Colors.white70)),
                ]))
              ]),
            ),
          ),
          SizedBox(height: 12),
          Card(color: Color(0xFF0D151A), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)), child: Padding(padding: EdgeInsets.all(12), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text('Detail Akademik', style: TextStyle(fontWeight: FontWeight.w600)),
            SizedBox(height: 8),
            Row(children: [Expanded(child: Text('Prodi')), Text(prodi)]),
            SizedBox(height: 6),
            Row(children: [Expanded(child: Text('Semester')), Text(semester)]),
          ]))),
          Spacer(),
          SizedBox(width: double.infinity, child: ElevatedButton.icon(onPressed: () => Navigator.pop(context), icon: Icon(Icons.arrow_back), label: Padding(padding: EdgeInsets.symmetric(vertical:12), child: Text('Kembali ke Dashboard')), style: ElevatedButton.styleFrom(shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)))))
        ]),
      ),
    );
  }
}
