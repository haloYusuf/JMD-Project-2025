import 'package:flutter/material.dart';
import 'package:tugas_sertifikasi/src/databases/database_helper.dart';
import 'package:tugas_sertifikasi/src/models/mahasiswa.dart';

class MahasiswaProvider with ChangeNotifier {
  List<Mahasiswa> _mahasiswas = [];
  final DatabaseHelper _dbHelper = DatabaseHelper.instance;

  List<Mahasiswa> get mahasiswas => _mahasiswas;

  Future<void> loadAllMahasiswa() async {
    _mahasiswas = await _dbHelper.getMahasiswas();
    notifyListeners();
  }

  Future<void> addMahasiswa(Mahasiswa mahasiswa) async {
    await _dbHelper.insertMahasiswa(mahasiswa);
    await loadAllMahasiswa();
  }

  Future<void> updateMahasiswa(Mahasiswa mahasiswa) async {
    await _dbHelper.updateMahasiswa(mahasiswa);
    await loadAllMahasiswa();
  }

  Future<void> deleteMahasiswa(int id) async {
    await _dbHelper.deleteMahasiswa(id);
    await loadAllMahasiswa();
  }

  bool isNimExist(String nim) {
    return _mahasiswas.any((element) => element.nim == nim);
  }
}
