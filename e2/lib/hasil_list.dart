import 'package:flutter/material.dart';
import 'mahasiswa.dart';
import 'input_form.dart';

class HasilList extends StatefulWidget {
  const HasilList({Key? key}) : super(key: key);
  @override
  _HasilListState createState() => _HasilListState();
}

class _HasilListState extends State<HasilList> {
  final List<Mahasiswa> _dataList = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Hasil Input')),
      body: ListView.builder(
        itemCount: _dataList.length,
        itemBuilder: (context, index) {
          final item = _dataList[index];
          return Card(
            margin: const EdgeInsets.all(10),
            child: ListTile(
              title: Text("${item.nama} (${item.nim})", style: const TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text(
                "Tempat/Tgl Lahir: ${item.tempatLahir}, ${item.tanggalLahir}\n"
                "Alamat: ${item.alamat}\n"
                "Jenis Kelamin: ${item.jenisKelamin}\n"
                "Status: ${item.status}\n"
                "Hobi: ${item.hobi.join(', ')}\n"
                "Notifikasi: ${item.aktifkanNotifikasi ? 'Aktif' : 'Nonaktif'}"
              ),
              trailing: IconButton(
                icon: const Icon(Icons.delete, color: Colors.red),
                onPressed: () => setState(() => _dataList.removeAt(index)),
              ),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (c) => InputForm(onSubmit: (d) => setState(() => _dataList.add(d)))),
        ),
      ),
    );
  }
}