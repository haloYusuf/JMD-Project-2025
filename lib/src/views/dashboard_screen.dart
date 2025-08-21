import 'package:flutter/material.dart';
import 'package:tugas_sertifikasi/src/constants/constant.dart';
import 'package:tugas_sertifikasi/src/views/informasi_screen.dart';
import 'package:tugas_sertifikasi/src/views/input_data_screen.dart';
import 'package:tugas_sertifikasi/src/views/list_data_screen.dart';
import 'package:tugas_sertifikasi/src/widgets/custom_button.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Dashboard')),
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsetsGeometry.symmetric(
          vertical: 16,
          horizontal: 32,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.max,
          spacing: 12,
          children: [
            Image.asset(
              '${Constant.assetImage}/mahasiswa_icon.png',
              width: 125,
              height: 125,
            ),
            CustomButton(
              icon: Icons.add_box,
              title: 'Lihat Data',
              backgroundColor: Colors.red,
              nextPage: ListDataScreen(),
            ),
            CustomButton(
              icon: Icons.add_box,
              title: 'Input Data',
              backgroundColor: Colors.blue,
              nextPage: InputDataScreen(),
            ),
            CustomButton(
              icon: Icons.info,
              title: 'Informasi',
              backgroundColor: Colors.green,
              nextPage: InformasiScreen(),
            ),
          ],
        ),
      ),
    );
  }
}
