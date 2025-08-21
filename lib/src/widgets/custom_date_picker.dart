import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class CustomDatePicker extends StatefulWidget {
  final TextEditingController controller;
  final bool isEnable;
  final bool isEditing;
  const CustomDatePicker({
    super.key,
    this.isEditing = false,
    this.isEnable = true,
    required this.controller,
  });

  @override
  State<CustomDatePicker> createState() => _CustomDatePickerState();
}

class _CustomDatePickerState extends State<CustomDatePicker> {
  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: widget.isEditing
          ? DateFormat('yyyy/MM/dd').parse(widget.controller.text)
          : DateTime.now(),
      firstDate: DateTime(1950),
      lastDate: DateTime.now(),
    );
    if (picked != null) {
      setState(() {
        widget.controller.text = DateFormat('yyyy/MM/dd').format(picked);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: widget.controller,
      decoration: const InputDecoration(
        labelText: 'Tanggal Lahir',
        prefixIcon: Icon(Icons.calendar_today),
      ),
      enabled: widget.isEnable,
      readOnly: true,
      onTap: () => _selectDate(context),
      validator: (value) =>
          value!.isEmpty ? 'Tanggal Lahir tidak boleh kosong' : null,
    );
  }
}
