import 'dart:async';
import 'package:delivery_partner/helper.dart/role_selection.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';


class IntroScreen extends StatefulWidget {
  const IntroScreen({super.key});

  @override
  State<IntroScreen> createState() => _IntroScreenState();
}

class _IntroScreenState extends State<IntroScreen> {
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    // Automatically transition to the Role Selection screen after 5 seconds
    _timer = Timer(const Duration(seconds: 5), () {
      if (mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => const RoleSelectionScreen(),
          ),
        );
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SizedBox.expand(
        child: Lottie.asset(
          "assets/lottie/Animation_Delivery Partner.lottie",
          decoder: (bytes) {
            return LottieComposition.decodeZip(bytes, filePicker: (files) {
              return files.firstWhere(
                (f) => f.name != 'manifest.json' && f.name.endsWith('.json'),
              );
            });
          },
          fit: BoxFit.contain,
        ),
      ),
    );
  }
}
