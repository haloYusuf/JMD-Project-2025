import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tugas_sertifikasi/src/models/mahasiswa.dart';
import 'package:tugas_sertifikasi/src/providers/mahasiswa_provider.dart';
import 'package:tugas_sertifikasi/src/views/detail_data_screen.dart';
import 'package:tugas_sertifikasi/src/views/input_data_screen.dart';
import 'package:tugas_sertifikasi/src/views/update_data_screen.dart';

class ListDataScreen extends StatelessWidget {
  const ListDataScreen({super.key});

  @override
  Widget build(BuildContext context) {
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      Provider.of<MahasiswaProvider>(context, listen: false).loadAllMahasiswa();
    });
    return Scaffold(
      appBar: AppBar(
        title: const Text('Data Mahasiswa'),
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back_ios),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const InputDataScreen()),
          );
        },
        child: Icon(Icons.add, size: 24),
      ),
      backgroundColor: Colors.white,
      body: Consumer<MahasiswaProvider>(
        builder: (context, value, child) {
          if (value.mahasiswas.isEmpty) {
            return const Center(child: Text('Tidak ada data mahasiswa.'));
          } else {
            return ListView.builder(
              itemCount: value.mahasiswas.length,
              itemBuilder: (context, index) {
                return ListTile(
                  title: Text(value.mahasiswas[index].nama),
                  onTap: () {
                    _showMahasiswaDialog(context, value.mahasiswas[index]);
                  },
                );
              },
            );
          }
        },
      ),
    );
  }

  void _showMahasiswaDialog(BuildContext context, Mahasiswa mahasiswa) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('Pilihan'),
          actionsAlignment: MainAxisAlignment.start,
          actions: <Widget>[
            TextButton(
              child: const Text('Lihat Data'),
              onPressed: () {
                Navigator.of(context).pop();
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        DetailDataScreen(mahasiswa: mahasiswa),
                  ),
                );
              },
            ),
            TextButton(
              child: const Text('Update Data'),
              onPressed: () {
                Navigator.of(context).pop();
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        UpdateDataScreen(mahasiswa: mahasiswa),
                  ),
                );
              },
            ),
            TextButton(
              child: const Text('Hapus Data'),
              onPressed: () {
                Provider.of<MahasiswaProvider>(
                  context,
                  listen: false,
                ).deleteMahasiswa(mahasiswa.id!);
                Navigator.of(context).pop();
              },
            ),
          ],
        );
      },
    );
  }
}
