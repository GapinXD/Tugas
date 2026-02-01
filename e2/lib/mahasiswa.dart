class Mahasiswa {
  String nim, nama, tempatLahir, tanggalLahir, alamat, jenisKelamin, status;
  List<String> hobi;
  bool aktifkanNotifikasi;

  Mahasiswa({
    required this.nim,
    required this.nama,
    required this.tempatLahir,
    required this.tanggalLahir,
    required this.alamat,
    required this.jenisKelamin,
    required this.status,
    required this.hobi,
    required this.aktifkanNotifikasi,
  });
}