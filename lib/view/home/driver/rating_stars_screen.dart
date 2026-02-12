import 'package:flutter/material.dart';

class RatingStars extends StatelessWidget {
  final String rating;
  final double size;
  final Color color;

  const RatingStars({
    super.key,
    required this.rating,
    this.size = 12,
    this.color = Colors.amber,
  });

  @override
  Widget build(BuildContext context) {
    double ratingValue = double.tryParse(rating) ?? 0.0;

    // Special case: "0.00" => show only 1 empty star
    if (ratingValue == 0) {
      return Icon(Icons.star_border, size: size, color: color);
    }

    int fullStars = ratingValue.floor();
    bool hasHalfStar = (ratingValue - fullStars) >= 0.5;
    int totalStars = hasHalfStar ? fullStars + 1 : fullStars;

    // Limit max stars to 5
    totalStars = totalStars.clamp(1, 5);

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(totalStars, (index) {
        if (index < fullStars) {
          return Icon(Icons.star, size: size, color: color);
        } else if (index == fullStars && hasHalfStar) {
          return Icon(Icons.star_half, size: size, color: color);
        } else {
          return Icon(Icons.star_border, size: size, color: color);
        }
      }),
    );
  }
}
