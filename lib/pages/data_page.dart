
import 'package:flutter/material.dart';
import '../main.dart';

class DataPage extends StatefulWidget {
  @override
  State<DataPage> createState() => _DataPageState();
}

class _DataPageState extends State<DataPage> {
  final _nameCtrl = TextEditingController();
  final _ageCtrl = TextEditingController();
  final _addressCtrl = TextEditingController();

  void _save(){
    final name = _nameCtrl.text.trim();
    final age = _ageCtrl.text.trim();
    final address = _addressCtrl.text.trim();
    if(name.isEmpty || age.isEmpty || address.isEmpty){
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Isi semua field')));
      return;
    }
    AppState.dataList.add({'name': name, 'age': age, 'address': address});
    _nameCtrl.clear(); _ageCtrl.clear(); _addressCtrl.clear();
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Data tersimpan')));
    Navigator.pop(context, true);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Input Data')),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(children: [
          Text('Form Input Data', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
          SizedBox(height: 12),
          TextField(controller: _nameCtrl, decoration: InputDecoration(labelText: 'Nama', border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)))),
          SizedBox(height: 12),
          TextField(controller: _ageCtrl, keyboardType: TextInputType.number, decoration: InputDecoration(labelText: 'Umur', border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)))),
          SizedBox(height: 12),
          TextField(controller: _addressCtrl, maxLines: 3, decoration: InputDecoration(labelText: 'Alamat', border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)))),
          SizedBox(height: 14),
          SizedBox(width: double.infinity, child: ElevatedButton(onPressed: _save, child: Padding(padding: EdgeInsets.symmetric(vertical:12), child: Text('Simpan Data')), style: ElevatedButton.styleFrom(shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)))))
        ]),
      ),
    );
  }
}
