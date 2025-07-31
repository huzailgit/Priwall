import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class RadarAnimation extends StatelessWidget {
  const RadarAnimation({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 200,
      height: 200,
      decoration: BoxDecoration(
        color: Colors.black.withOpacity(0.3),
        shape: BoxShape.circle,
      ),
      child: Lottie.asset(
        'assets/animations/radar.json',
        fit: BoxFit.contain,
      ),
    );
  }
}
