import 'dart:ui';

class BasketModel {
  final String title;
  final String image;
  final int price;
  final Color? color;

  BasketModel({
    this.color,
    required this.price,
    required this.title,
    required this.image,
  });
}
