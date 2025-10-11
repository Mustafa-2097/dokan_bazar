import 'package:flutter/material.dart';

class CustomIconButton extends StatelessWidget {
  final IconData icon;
  final Color bgColor;
  final Color color;

  const CustomIconButton({
    super.key,
    required this.icon,
    required this.bgColor,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;

    return Container(
      height: screenHeight * 0.054,
      width: screenWidth * 0.11,
      decoration: BoxDecoration(
        color: bgColor,
        border: Border.all(width: 0.4, color: Colors.grey),
        borderRadius: BorderRadius.circular(15),
      ),
      child: Icon(icon, color: color),
    );
  }
}

