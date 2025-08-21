import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tugas_sertifikasi/src/models/mahasiswa.dart';
import 'package:tugas_sertifikasi/src/providers/mahasiswa_provider.dart';
import 'package:tugas_sertifikasi/src/widgets/custom_date_picker.dart';
import 'package:tugas_sertifikasi/src/widgets/custom_dropdown.dart';
import 'package:tugas_sertifikasi/src/widgets/custom_form_text_field.dart';

class InputDataScreen extends StatelessWidget {
  const InputDataScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final nimController = TextEditingController();
    final namaController = TextEditingController();
    final emailController = TextEditingController();
    final prodiController = TextEditingController();
    final noHpController = TextEditingController();
    final tglLahirController = TextEditingController();
    final alamatController = TextEditingController();
    String? jenisKelamin;

    return Scaffold(
      appBar: AppBar(
        title: Text('Input Data'),
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back_ios, size: 24),
        ),
      ),
      backgroundColor: Colors.white,
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          if (nimController.text.isEmpty ||
              namaController.text.isEmpty ||
              tglLahirController.text.isEmpty ||
              alamatController.text.isEmpty ||
              jenisKelamin == null) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Mohon Lengkapi Data.')),
            );
          } else {
            final mahasiswaProvider = Provider.of<MahasiswaProvider>(
              context,
              listen: false,
            );
            if (mahasiswaProvider.isNimExist(nimController.text)) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('NIM Sudah Digunakan.')),
              );
            } else {
              final mahasiswa = Mahasiswa(
                nim: nimController.text,
                nama: namaController.text,
                email: emailController.text,
                prodi: prodiController.text,
                nohp: noHpController.text,
                tanggalLahir: tglLahirController.text,
                jenisKelamin: jenisKelamin!,
                alamat: alamatController.text,
              );
              mahasiswaProvider.addMahasiswa(mahasiswa);
              Navigator.pop(context);
            }
          }
        },
        child: Icon(Icons.save),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: ListView(
          children: [
            CustomFormTextField(
              controller: nimController,
              icon: Icons.edit,
              label: 'NIM',
            ),
            SizedBox(height: 12),
            CustomFormTextField(
              controller: namaController,
              icon: Icons.group,
              label: 'Nama',
            ),
            SizedBox(height: 12),
            CustomFormTextField(
              controller: emailController,
              icon: Icons.email,
              label: 'Email',
            ),
            SizedBox(height: 12),
            CustomFormTextField(
              controller: prodiController,
              icon: Icons.location_city,
              label: 'Program Studi',
            ),
            SizedBox(height: 12),
            CustomFormTextField(
              controller: noHpController,
              icon: Icons.phone,
              label: 'Nomor HP',
            ),
            SizedBox(height: 12),
            CustomDatePicker(controller: tglLahirController),
            SizedBox(height: 12),
            CustomDropdown(
              collection: ['Laki-laki', 'Perempuan'],
              icon: Icons.person,
              label: 'Jenis Kelamin',
              onChanged: (p0) {
                jenisKelamin = p0;
              },
            ),
            SizedBox(height: 12),
            CustomFormTextField(
              controller: alamatController,
              icon: Icons.pin_drop,
              label: 'Alamat',
            ),
            SizedBox(height: 12),
          ],
        ),
      ),
    );
  }
}
