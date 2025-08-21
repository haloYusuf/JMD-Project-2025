import 'package:flutter/material.dart';
import 'package:tugas_sertifikasi/src/constants/constant.dart';
import 'package:tugas_sertifikasi/src/models/mahasiswa.dart';
import 'package:tugas_sertifikasi/src/widgets/custom_form_text_field.dart';

class DetailDataScreen extends StatelessWidget {
  final Mahasiswa mahasiswa;
  const DetailDataScreen({super.key, required this.mahasiswa});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Detail Data'),
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back_ios, size: 24),
        ),
      ),
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 12),
        child: ListView(
          children: [
            Container(
              alignment: Alignment.center,
              child: Image.asset(
                '${Constant.assetImage}/mahasiswa_icon.png',
                width: 100,
                height: 100,
              ),
            ),
            CustomFormTextField(
              controller: TextEditingController(),
              icon: Icons.edit,
              isEdited: false,
              label: mahasiswa.nim,
            ),
            SizedBox(height: 12),
            CustomFormTextField(
              controller: TextEditingController(),
              icon: Icons.group,
              isEdited: false,
              label: mahasiswa.nama,
            ),
            SizedBox(height: 12),
            CustomFormTextField(
              controller: TextEditingController(),
              icon: Icons.email,
              isEdited: false,
              label: mahasiswa.email,
            ),
            SizedBox(height: 12),
            CustomFormTextField(
              controller: TextEditingController(),
              icon: Icons.location_city,
              isEdited: false,
              label: mahasiswa.prodi,
            ),
            SizedBox(height: 12),
            CustomFormTextField(
              controller: TextEditingController(),
              icon: Icons.phone,
              isEdited: false,
              label: mahasiswa.nohp,
            ),
            SizedBox(height: 12),
            CustomFormTextField(
              controller: TextEditingController(),
              icon: Icons.date_range,
              isEdited: false,
              label: mahasiswa.tanggalLahir,
            ),
            SizedBox(height: 12),
            CustomFormTextField(
              controller: TextEditingController(),
              icon: Icons.person,
              isEdited: false,
              label: mahasiswa.jenisKelamin,
            ),
            SizedBox(height: 12),
            CustomFormTextField(
              controller: TextEditingController(),
              icon: Icons.pin_drop,
              isEdited: false,
              label: mahasiswa.alamat,
            ),
          ],
        ),
      ),
    );
  }
}
