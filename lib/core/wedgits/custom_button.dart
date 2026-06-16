import 'package:flutter/material.dart';

class CustomGeneralButton extends StatelessWidget {
  final String text;
  final VoidCallback onTap;

  const CustomGeneralButton({
     super.key, 
    required this.text,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color.fromARGB(255, 225, 223, 223),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
      onPressed: onTap,
      child: Text(
        text,
        style: const TextStyle(
          fontSize:15,
          fontWeight: FontWeight.bold,
          color: Color.fromARGB(255, 125, 4, 121),
        ),
      ),
    );
  }
}
