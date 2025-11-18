import 'package:flutter/material.dart';

class CustomTextField extends StatelessWidget {
  final IconData? icon;
  final String hintText;
  final bool obscureText;
  final Widget? suffixIcon;
  final Color? color;

  const CustomTextField({
    super.key,
    this.icon,
    required this.hintText,
    this.obscureText = false,
    this.suffixIcon,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.symmetric(horizontal: 10),
      elevation: 3,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(40)),
      ),
      child: TextField(
        obscureText: obscureText,
        decoration: InputDecoration(
          prefixIcon: Icon(icon, color: Colors.grey),
          suffixIcon: suffixIcon,
          hintText: hintText,
          hintStyle: TextStyle(color: Colors.grey),
          filled: true,
          fillColor: color ?? Colors.white,
          border: OutlineInputBorder(
            borderSide: BorderSide.none,
            borderRadius: BorderRadius.all(Radius.circular(40)),
          ),
          contentPadding: EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        ),
      ),
    );
  }
}

class CustomDropdown extends StatelessWidget {
  final String? selectedValue;
  final List<String> items;
  final ValueChanged<String?> onChanged;
  final String hint;

  const CustomDropdown({
    super.key,
    required this.items,
    required this.onChanged,
    required this.hint,
    this.selectedValue,
  });

  @override
  Widget build(BuildContext context) {
    final validSelectedValue = items.contains(selectedValue)
        ? selectedValue
        : null;

    return Card(
      margin: EdgeInsets.symmetric(horizontal: 10),
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(40)),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 4),
        child: DropdownButtonHideUnderline(
          child: DropdownButton<String>(
            onChanged: onChanged,
            value: validSelectedValue,
            hint: Text(
              hint,
              style: TextStyle(color: Colors.grey[600], fontSize: 16),
            ),
            isExpanded: true,
            icon: Icon(Icons.keyboard_arrow_down, color: Colors.blue[800]),
            borderRadius: BorderRadius.circular(16),
            dropdownColor: Colors.white,
            style: TextStyle(
              fontSize: 16,
              color: Colors.black,
              fontWeight: FontWeight.w500,
            ),
            items: items.map((item) {
              return DropdownMenuItem<String>(value: item, child: Text(item));
            }).toList(),
          ),
        ),
      ),
    );
  }
}
