import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';
import 'package:tugas_sertifikasi/src/models/mahasiswa.dart';

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._privateConstructor();
  static Database? _database;

  DatabaseHelper._privateConstructor();

  Future<void> _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE mahasiswas(
        id INTEGER PRIMARY KEY,
        nim TEXT UNIQUE,
        nama TEXT,
        email TEXT,
        prodi TEXT,
        nohp TEXT,
        tanggalLahir TEXT,
        jenisKelamin TEXT,
        alamat TEXT
      )
    ''');
  }

  Future<Database> _initDatabase() async {
    String path = join(await getDatabasesPath(), 'mahasiswa_database.db');
    return await openDatabase(path, version: 1, onCreate: _onCreate);
  }

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  Future<int> insertMahasiswa(Mahasiswa mahasiswa) async {
    Database db = await instance.database;
    return await db.insert('mahasiswas', mahasiswa.toMap());
  }

  Future<List<Mahasiswa>> getMahasiswas() async {
    Database db = await instance.database;
    final List<Map<String, dynamic>> maps = await db.query('mahasiswas');
    return List.generate(
      maps.length,
      (index) => Mahasiswa.fromMap(maps[index]),
    );
  }

  Future<int> updateMahasiswa(Mahasiswa mahasiswa) async {
    Database db = await instance.database;
    return await db.update(
      'mahasiswas',
      mahasiswa.toMap(),
      where: 'id = ?',
      whereArgs: [mahasiswa.id],
    );
  }

  Future<int> deleteMahasiswa(int id) async {
    Database db = await instance.database;
    return await db.delete(
      'mahasiswas',
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}
