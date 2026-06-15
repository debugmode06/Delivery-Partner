import 'package:delivery_partner/view/Support_agent_login/registration/view/support_agent_registration.dart';
import 'package:delivery_partner/view/captain_login/onboarding_screen/view/login_screen.dart' as captain_login;
import 'package:delivery_partner/view/agent_login/onboarding_screen/view/login_screen.dart' as agent_login;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class RoleCard extends StatelessWidget {
  final String image;
  final String title;
  final String description;
  final Color cardColor;
  final Color buttonColor;
  final VoidCallback? onTap;

  const RoleCard({
    super.key,
    required this.image,
    required this.title,
    required this.description,
    required this.cardColor,
    required this.buttonColor,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 260,
        decoration: BoxDecoration(
          color: buttonColor,
          borderRadius: BorderRadius.circular(25),
        ),
        child: Container(
          margin: const EdgeInsets.only(bottom: 6),
          padding: const EdgeInsets.all(15),
          decoration: BoxDecoration(
            color: cardColor,
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(25),
              topRight: Radius.circular(25),
              bottomLeft: Radius.circular(19),
              bottomRight: Radius.circular(19),
            ),
          ),
          child: Column(
            children: [
              CircleAvatar(
                radius: 45,
                backgroundColor: Colors.white,
                child: Image.asset(image, height: 70),
              ),

              const SizedBox(height: 15),

              Text(
                title,
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: buttonColor,
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                ),
              ),

              const SizedBox(height: 10),

              Text(
                description,
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 12, color: Colors.black54),
              ),

              const Spacer(),

              CircleAvatar(
                radius: 20,
                backgroundColor: buttonColor,
                child: const Icon(Icons.arrow_forward, color: Colors.white),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class RoleSelectionScreen extends StatelessWidget {
  const RoleSelectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              Stack(
                children: [
                  ClipRRect(
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(30),
                      topRight: Radius.circular(30),
                    ),
                    child: Image.asset(
                      "assets/images/truck_banner.png",
                      height: 350,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                  ),
                  // Overlay Image
                  Positioned(
                    bottom: -210,
                    child: Image.asset(
                      "assets/images/redDesign.png",
                      height: 480,
                      width: 500,
                    ),
                  ),
                  Positioned(
                    bottom: -226,
                    child: Image.asset(
                      "assets/images/whiteDesign.png",
                      height: 480,
                      width: 500,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 10),

              /// LOGO & TITLE
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset("assets/images/logo.png", height: 31),
                  const SizedBox(width: 10),
                ],
              ),

              const SizedBox(height: 30),

              /// ROLE CARDS
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  children: [
                    Expanded(
                      child: RoleCard(
                        image: "assets/images/captain.png",
                        title: "I'm Captain",
                        description:
                            "Individual delivery partner who accepts job and track payments",
                        cardColor: const Color(0xffFBECEE),
                        buttonColor: const Color(0xffE53950),
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  const captain_login.LoginScreen(isAgent: false),
                            ),
                          );
                        },
                      ),
                    ),

                    const SizedBox(width: 15),

                    Expanded(
                      child: RoleCard(
                        image: "assets/images/agent.png",
                        title: "I'm an Agent",
                        description:
                            "Agent who recruits delivery partner under them",
                        cardColor: const Color(0xffEEF6FF),
                        buttonColor: const Color(0xff2196F3),
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  const agent_login.LoginScreen(),
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 60),

              /// SUPPORT CODE BUTTON
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const SupportAgentCodeScreen(),
                      ),
                    );
                  },
                  child: CustomPaint(
                    painter: DashedStadiumPainter(
                      color: const Color(0xffF4A8B2),
                      strokeWidth: 1,
                      dashWidth: 5,
                      dashSpace: 4,
                    ),

                    child: Container(
                      alignment: Alignment.center,
                      width: double.infinity,
                      height: 50,
                      child: Text(
                        "I already have an Support Agent Code",
                        style: GoogleFonts.radioCanada(
                          color: const Color(0xffE53950),
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}

class DashedStadiumPainter extends CustomPainter {
  final Color color;
  final double strokeWidth;
  final double dashWidth;
  final double dashSpace;

  DashedStadiumPainter({
    required this.color,
    this.strokeWidth = 1.0,
    this.dashWidth = 5.0,
    this.dashSpace = 3.0,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke;

    final path = Path()
      ..addRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTWH(0, 0, size.width, size.height),
          Radius.circular(size.height / 2),
        ),
      );

    // Draw dashed path
    final dashedPath = Path();
    double distance = 0.0;
    bool draw = true;

    for (final metric in path.computeMetrics()) {
      while (distance < metric.length) {
        final len = draw ? dashWidth : dashSpace;
        if (draw) {
          dashedPath.addPath(
            metric.extractPath(distance, distance + len),
            Offset.zero,
          );
        }
        distance += len;
        draw = !draw;
      }
    }
    canvas.drawPath(dashedPath, paint);
  }

  @override
  bool shouldRepaint(covariant DashedStadiumPainter oldDelegate) {
    return oldDelegate.color != color ||
        oldDelegate.strokeWidth != strokeWidth ||
        oldDelegate.dashWidth != dashWidth ||
        oldDelegate.dashSpace != dashSpace;
  }
}
