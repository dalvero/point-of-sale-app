import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';

class AutoImageSlider extends StatelessWidget {
  // PROPERTI UNTUK MENAMPUNG LIST GAMBAR
  final List<String> imageList;

  // KONSTRUKTOR DENGAN PARAMETER GAMBAR YANG DIBUTUHKAN
  const AutoImageSlider({super.key, required this.imageList});

  @override
  Widget build(BuildContext context) {
    return CarouselSlider(
      // 3. MENGGUNAKAN PROPERTI imageList YANG DITERIMA
      items: imageList.map((item) => Center(
        child: Image.asset(
          item, 
          fit: BoxFit.cover, 
          width: 1000.0,
        )
      )).toList(),
      options: CarouselOptions(
        autoPlay: true,
        autoPlayInterval: const Duration(seconds: 4),
        enlargeCenterPage: true,
        aspectRatio: 2.0,
        viewportFraction: 0.8,
      ),
    );
  }
}