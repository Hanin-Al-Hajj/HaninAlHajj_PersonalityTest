import 'package:flutter/material.dart';

class StartButton extends StatelessWidget {
  const StartButton({
    super.key,
    required this.onTap,
    required this.text,
    required this.icon,
  });

  final void Function() onTap;
  final String text;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton.icon(
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.white,
        foregroundColor: Colors.deepPurpleAccent,
      ),
      onPressed: onTap,
      label: Text(text, style: TextStyle(color: Colors.deepPurpleAccent)),
      icon: Icon(icon, color: Colors.deepPurpleAccent),
    );
  }
}
