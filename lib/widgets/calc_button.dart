import 'package:flutter/material.dart';

class CalcButton extends StatelessWidget {
  final String text;
  final Color? bgColor;
  final Color? textColor;
  final VoidCallback onTap;
  final bool isWide;

  const CalcButton({
    super.key,
    required this.text,
    this.bgColor,
    this.textColor,
    required this.onTap,
    this.isWide = false,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final baseColor = bgColor ?? (isDark ? Colors.grey[850]! : Colors.white);
    final shadowDark = isDark ? Colors.black : Colors.grey[400]!;
    final shadowLight = isDark ? Colors.grey[700]! : Colors.white;

    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 100),
        width: isWide ? double.infinity : null,
        height: double.infinity,
        margin: const EdgeInsets.all(6),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [baseColor, baseColor.withOpacity(0.8)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
                color: shadowDark, offset: const Offset(4, 4), blurRadius: 10),
            BoxShadow(
                color: shadowLight,
                offset: const Offset(-4, -4),
                blurRadius: 10),
          ],
        ),
        child: Center(
          child: Text(
            text,
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: textColor ?? (isDark ? Colors.white : Colors.black87),
            ),
          ),
        ),
      ),
    );
  }
}
