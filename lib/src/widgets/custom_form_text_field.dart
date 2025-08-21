import 'package:flutter/material.dart';

class CustomFormTextField extends StatefulWidget {
  final TextEditingController controller;
  final IconData icon;
  final String label;
  final String? hint;
  final bool isEdited;
  const CustomFormTextField({
    super.key,
    required this.icon,
    required this.controller,
    required this.label,
    this.isEdited = true,
    this.hint,
  });

  @override
  State<CustomFormTextField> createState() => _CustomFormTextFieldState();
}

class _CustomFormTextFieldState extends State<CustomFormTextField> {
  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: widget.controller,
      enabled: widget.isEdited,
      decoration: InputDecoration(
        prefixIcon: Icon(widget.icon, size: 24, color: Colors.black),
        labelText: widget.label,
      ),
    );
  }
}