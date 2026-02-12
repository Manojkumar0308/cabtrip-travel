
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../const/svg/AppSVG.dart';

class RotatingProgressBar extends StatefulWidget {
  final double progress; // Progress value from 0.0 to 1.0

  const RotatingProgressBar({Key? key, required this.progress}) : super(key: key);

  @override
  _RotatingProgressBarState createState() => _RotatingProgressBarState();
}

class _RotatingProgressBarState extends State<RotatingProgressBar>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    )..repeat(); // Loops indefinitely
  }

  @override
  void dispose() {
    _controller.dispose(); // Dispose of the controller when done
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return RotationTransition(
      turns: _controller,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // SvgPicture.asset(
          //   AppSVG.progressBarSVG, // Replace with the path to your SVG
          //   width: 250, // Adjust size as needed
          // ),
          Positioned.fill(
            child: FractionallySizedBox(
              alignment: Alignment.centerLeft,
              widthFactor: widget.progress, // Adjust this based on progress

            ),
          ),
        ],
      ),
    );
  }
}
