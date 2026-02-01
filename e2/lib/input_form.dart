import 'package:flutter/material.dart';
import 'mahasiswa.dart';

class InputForm extends StatefulWidget {
  final Function(Mahasiswa) onSubmit;
  const InputForm({Key? key, required this.onSubmit}) : super(key: key);

  @override
  _InputFormState createState() => _InputFormState();
}

class _InputFormState extends State<InputForm> {
  final _formKey = GlobalKey<FormState>();

  final _nimController = TextEditingController();
  final _namaController = TextEditingController();
  final _tempatController = TextEditingController();
  final _tanggalController = TextEditingController();
  final _alamatController = TextEditingController();

  String? _jk;
  String _status = 'Mahasiswa';
  bool _notif = false;
  bool _setuju = false; // Untuk checkbox persetujuan

  Map<String, bool> _hobiList = {
    'Membaca': false,
    'Olahraga': false,
    'Musik': false,
    'Traveling': false,
  };

  final List<Map<String, dynamic>> _hobiData = [
    {'nama': 'Membaca', 'icon': Icons.menu_book},
    {'nama': 'Olahraga', 'icon': Icons.fitness_center},
    {'nama': 'Musik', 'icon': Icons.music_note},
    {'nama': 'Traveling', 'icon': Icons.airplanemode_active},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Ahmad Thariq - Form Input')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildTextField(_nimController, 'NIM', Icons.vpn_key),
              _buildTextField(_namaController, 'Nama Lengkap', Icons.people),
              _buildTextField(_tempatController, 'Tempat Lahir', Icons.home),
              _buildTextField(_tanggalController, 'Tanggal Lahir', Icons.calendar_today),
              _buildTextField(_alamatController, 'Alamat', Icons.location_on),

              // Dropdown Jenis Kelamin
              DropdownButtonFormField<String>(
                decoration: const InputDecoration(
                  prefixIcon: Icon(Icons.person),
                  labelText: 'Jenis Kelamin',
                  enabledBorder: UnderlineInputBorder(borderSide: BorderSide(color: Colors.grey)),
                ),
                items: ['Laki-laki', 'Perempuan']
                    .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                    .toList(),
                onChanged: (val) => setState(() => _jk = val),
              ),

              const SizedBox(height: 20),
              const Text("Status:", style: TextStyle(fontWeight: FontWeight.bold)),
              _buildRadio('Mahasiswa', Icons.school),
              _buildRadio('Dosen', Icons.person),
              _buildRadio('Staff', Icons.work),

              const SizedBox(height: 20),
              const Text("Hobi:", style: TextStyle(fontWeight: FontWeight.bold)),
              ..._hobiData.map((h) => CheckboxListTile(
                contentPadding: EdgeInsets.zero,
                secondary: Icon(h['icon'], color: Colors.black87), 
                title: Text(h['nama']),
                value: _hobiList[h['nama']],
                dense: true,
                controlAffinity: ListTileControlAffinity.trailing, 
                onChanged: (v) => setState(() => _hobiList[h['nama']] = v!),
              )).toList(),

              const SizedBox(height: 10),

              // Switch Notifikasi (Hanya satu kali)
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                secondary: const Icon(Icons.notifications, color: Colors.black87),
                title: const Text("Aktifkan Notifikasi"),
                value: _notif,
                onChanged: (v) => setState(() => _notif = v),
              ),

              // Checkbox Persetujuan (Sesuai Gambar)
              CheckboxListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text("Saya menyetujui syarat dan ketentuan", style: TextStyle(fontSize: 14)),
                value: _setuju,
                controlAffinity: ListTileControlAffinity.trailing,
                onChanged: (v) => setState(() => _setuju = v!),
              ),

              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: _submit,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFF5F2FF), // Warna ungu muda tombol seperti di gambar
                  foregroundColor: Colors.deepPurple,
                  minimumSize: const Size(double.infinity, 45),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                ),
                child: const Text("Submit"),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _submit() {
    if (_formKey.currentState!.validate() && _jk != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Data tersimpan'), backgroundColor: Colors.green),
      );
      // Logika simpan atau Navigator.pop
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Data tidak lengkap'), backgroundColor: Colors.black87),
      );
    }
  }

  Widget _buildTextField(TextEditingController ctrl, String label, IconData icon) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: TextFormField(
        controller: ctrl,
        decoration: InputDecoration(
          labelText: label, 
          prefixIcon: Icon(icon),
          enabledBorder: const UnderlineInputBorder(borderSide: BorderSide(color: Colors.grey)),
        ),
      ),
    );
  }

  Widget _buildRadio(String val, IconData icon) {
    return RadioListTile(
      contentPadding: EdgeInsets.zero,
      title: Row(
        children: [Icon(icon, size: 20), const SizedBox(width: 10), Text(val)],
      ),
      value: val,
      groupValue: _status,
      onChanged: (v) => setState(() => _status = v.toString()),
    );
  }
}