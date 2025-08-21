import 'package:flutter/material.dart';

class CustomDropdown extends StatefulWidget {
  final String? initialValue;
  final Function(String?) onChanged;
  final String label;
  final List<String> collection;
  final IconData icon;
  const CustomDropdown({
    super.key,
    required this.onChanged,
    this.initialValue,
    required this.label,
    required this.collection,
    required this.icon,
  });

  @override
  State<CustomDropdown> createState() => _CustomDropdownState();
}

class _CustomDropdownState extends State<CustomDropdown> {
  String? _selectedValue;

  @override
  void initState() {
    super.initState();
    _selectedValue = widget.initialValue;
  }

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<String>(
      value: _selectedValue,
      decoration: InputDecoration(
        labelText: widget.label,
        prefixIcon: Icon(widget.icon),
      ),
      items: widget.collection.map((String value) {
        return DropdownMenuItem<String>(value: value, child: Text(value));
      }).toList(),
      onChanged: (String? newValue) {
        setState(() {
          _selectedValue = newValue;
        });
        widget.onChanged(newValue);
      },
      validator: (value) => value == null ? 'Pilih jenis kelamin' : null,
    );
  }
}
