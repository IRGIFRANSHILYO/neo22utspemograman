
import 'package:flutter/material.dart';
import '../main.dart';

class DashboardPage extends StatefulWidget {
  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('NeoDash'),
        actions: [
          IconButton(icon: Icon(Icons.notifications_none), onPressed: () => ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Belum ada notifikasi'))))
        ],
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Halo, ${AppState.userName.split(' ').first} 👋', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            SizedBox(height: 12),
            ClipRRect(borderRadius: BorderRadius.circular(14), child: Image.asset('assets/banner_dark.png', height: 140, width: double.infinity, fit: BoxFit.cover)),
            SizedBox(height: 16),
            GridView.count(
              crossAxisCount: 3,
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              children: [
                _menuCard(context, Icons.person, 'Profil', () async { await Navigator.pushNamed(context, '/profile'); setState((){}); }),
                _menuCard(context, Icons.note_add, 'Data', () async { var res = await Navigator.pushNamed(context, '/data'); if(res == true) setState((){}); }),
                _menuCard(context, Icons.settings, 'Pengaturan', () async { var res = await Navigator.pushNamed(context, '/settings'); if(res == true) setState((){}); }),
              ],
            ),
            SizedBox(height: 18),
            Text('Data Tersimpan', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
            SizedBox(height: 8),
            if(AppState.dataList.isEmpty)
              Container(
                padding: EdgeInsets.all(18),
                decoration: BoxDecoration(color: Color(0xFF0F1720), borderRadius: BorderRadius.circular(12)),
                child: Center(child: Text('Belum ada data. Tekan menu Data untuk menambah.', style: TextStyle(color: Colors.white54))),
              )
            else
              Column(children: AppState.dataList.reversed.map((d){
                return Card(
                  color: Color(0xFF0D151A),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  child: ListTile(
                    title: Text(d['name'] ?? '', style: TextStyle(color: Colors.white)),
                    subtitle: Text(d['address'] ?? '', style: TextStyle(color: Colors.white70)),
                    trailing: Text(d['age'] ?? '', style: TextStyle(color: Colors.white60)),
                  ),
                );
              }).toList()),
            SizedBox(height: 20),
            Text('Akun', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
            SizedBox(height: 8),
            Card(
              color: Color(0xFF0D151A),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              child: ListTile(
                leading: CircleAvatar(backgroundImage: AssetImage('assets/avatar_dark.png')),
                title: Text(AppState.userName),
                subtitle: Text(AppState.email),
                trailing: IconButton(icon: Icon(Icons.logout), onPressed: (){ Navigator.pushReplacementNamed(context, '/'); }),
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget _menuCard(BuildContext context, IconData icon, String title, VoidCallback onTap){
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        decoration: BoxDecoration(color: Color(0xFF0D151A), borderRadius: BorderRadius.circular(12)),
        child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [Icon(icon, size: 28), SizedBox(height: 8), Text(title)]),
      ),
    );
  }
}
