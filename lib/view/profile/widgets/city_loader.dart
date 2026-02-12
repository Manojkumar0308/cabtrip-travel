import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class CityScreenLoader extends StatelessWidget {
  const CityScreenLoader({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 50, // fixed height
      margin: const EdgeInsets.symmetric(vertical: 4, horizontal: 16),
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.2),
            blurRadius: 3,
            offset: const Offset(1, 1),
          ),
        ],
      ),
      child: Row(
        children: [
          Shimmer.fromColors(
            baseColor: Colors.grey.shade300,
            highlightColor: Colors.grey.shade100,
            child: CircleAvatar(
              radius: 20, // fixed size
              backgroundColor: Colors.grey,
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Shimmer.fromColors(
              baseColor: Colors.grey.shade300,
              highlightColor: Colors.grey.shade100,
              child: Container(
                height: 15,
                // Give a fixed width instead of double.infinity
                width: MediaQuery.of(context).size.width - 100,
                color: Colors.grey,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
