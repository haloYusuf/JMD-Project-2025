class Mahasiswa {
  int? id;
  String nim;
  String nama;
  String email;
  String prodi;
  String nohp;
  String tanggalLahir;
  String jenisKelamin;
  String alamat;

  Mahasiswa({
    this.id,
    required this.nim,
    required this.nama,
    required this.email,
    required this.nohp,
    required this.prodi,
    required this.tanggalLahir,
    required this.jenisKelamin,
    required this.alamat,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'nim': nim,
      'nama': nama,
      'email': email,
      'prodi': prodi,
      'nohp': nohp,
      'tanggalLahir': tanggalLahir,
      'jenisKelamin': jenisKelamin,
      'alamat': alamat,
    };
  }

  factory Mahasiswa.fromMap(Map<String, dynamic> map) {
    return Mahasiswa(
      id: map['id'],
      nim: map['nim'],
      nama: map['nama'],
      email: map['email'],
      prodi: map['prodi'],
      nohp: map['nohp'],
      tanggalLahir: map['tanggalLahir'],
      jenisKelamin: map['jenisKelamin'],
      alamat: map['alamat'],
    );
  }
}
