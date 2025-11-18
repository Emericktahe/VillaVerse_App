import 'package:flutter/material.dart';

class MenuProfile extends StatelessWidget {
  final IconData icons;
  final String label;
  const MenuProfile({super.key, required this.icons, required this.label});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icons, size: 25, color: Colors.black),
      title: Text(
        label,
        style: TextStyle(color: Colors.black, fontSize: 18),
      ),
      trailing: Icon(Icons.arrow_forward_ios, color: Colors.black),
    );
  }
}
