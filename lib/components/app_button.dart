// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';

// ENUM UNTUK JENIS BUTTON FILLED DAN OUTLINED
enum AppButtonType { filled, outlined }

class AppButton extends StatelessWidget {
  final String text;                 // TEKS UNTUK TOMBOL
  final VoidCallback onPressed;      // ACTION PRESSED
  final double? width;               // LEBAR TOMBOL (OPSIONAL)
  final double? height;              // TINGGI TOMBOL (OPSIONAL)
  final double? rounded;             // ROUNDER CORNER TOMBOL (OPSIONAL)
  final Color? color;                // WARNA UTAMA (OPSIONAL)
  final Color? textColor;            // WARNA TEKS (OPSIONAL)
  final AppButtonType type;          // JENIS TOMBOL (FILLED/OUTLINED)
  final Widget? icon;                // ICON DI KIRI TEKS (OPSIONAL)

  const AppButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.width,
    this.height,
    this.rounded,
    this.color,
    this.textColor,
    this.type = AppButtonType.filled,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    final Color defaultColor = color ?? Theme.of(context).primaryColor;

    return SizedBox(
      width: width,
      height: height,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ButtonStyle(
          // BACKGROUND BUTTON
          backgroundColor: MaterialStateProperty.all(
            type == AppButtonType.outlined ? Colors.white : defaultColor,
          ),

          // WARNA TEKS/ICON
          foregroundColor: MaterialStateProperty.all(
            textColor ??
                (type == AppButtonType.outlined ? defaultColor : Colors.white),
          ),

          // BORDER HANYA UNTUK OUTLINED
          side: type == AppButtonType.outlined
              ? MaterialStateProperty.all(
                  BorderSide(color: defaultColor, width: 1.5),
                )
              : null,

          // BENTUK TOMBOL (ROUNDED CORNER)
          shape: MaterialStateProperty.all(
            RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(rounded ?? 8), 
            ),
          ),

          // PADDING DI DALAM TOMBOL
          padding: MaterialStateProperty.all(
            const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            if (icon != null) ...[
              icon!,
              const SizedBox(width: 8),
            ],
            Text(
              text,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
