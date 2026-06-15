import 'package:flutter/material.dart';

class OnboardingBanner extends StatelessWidget {
  final double height;

  const OnboardingBanner({
    super.key,
    this.height = 350,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        ClipRRect(
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(30),
            topRight: Radius.circular(30),
          ),
          child: Image.asset(
            "assets/images/truck_banner.png",
            height: height,
            width: double.infinity,
            fit: BoxFit.cover,
          ),
        ),
        // Overlay Image
        Positioned(
          bottom: -210,
          child: Image.asset(
            "assets/images/whiteDesign2.png",
            height: 480,
            width: 500,
          ),
        ),
        Positioned(
          bottom: -226,
          child: Image.asset(
            "assets/images/redDesign2.png",
            height: 480,
            width: 500,
          ),
        ),
      ],
    );
  }
}
