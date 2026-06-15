import 'dart:async';
import 'package:delivery_partner/helper.dart/custom_app_bar.dart';
import 'package:delivery_partner/view/captain_login/bottom_nav_bar/view/bottom_nav_bar.dart';
import 'package:delivery_partner/view/captain_login/sos/view/emergency_contact.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SOSPage extends StatefulWidget {
  const SOSPage({super.key});

  @override
  State<SOSPage> createState() => _SOSPageState();
}

class _SOSPageState extends State<SOSPage> {
  Timer? _holdTimer;
  bool _isHolding = false;
  bool _sosActivated = false;

  void _startHold() {
    if (_sosActivated) return;
    _holdTimer?.cancel();
    setState(() {
      _isHolding = true;
    });

    const tick = Duration(milliseconds: 50);
    int ticks = 0;
    _holdTimer = Timer.periodic(tick, (timer) {
      ticks += 1;
      final progress = ticks / 60;
      if (progress >= 1.0) {
        timer.cancel();
        _activateSOS();
        return;
      }
    });
  }

  void _cancelHold() {
    if (_sosActivated) return;
    _holdTimer?.cancel();
    setState(() {
      _isHolding = false;
    });
  }

  void _activateSOS() {
    setState(() {
      _isHolding = false;
      _sosActivated = true;
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('SOS activated. Help is on the way.'),
        duration: Duration(seconds: 2),
      ),
    );
    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) {
        setState(() {
          _sosActivated = false;
        });
      }
    });
  }

  @override
  void dispose() {
    _holdTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: const CustomAppBar(),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  GestureDetector(
                    onTap: () => Navigator.of(context).maybePop(),
                    child: Container(
                      width: 42,
                      height: 42,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(
                        Icons.arrow_back,
                        color: Colors.black,
                        size: 22,
                      ),
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 12,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: Colors.grey.shade300),
                    ),
                    child: Row(
                      children: const [
                        Icon(
                          Icons.place_outlined,
                          color: Color(0xFFDC3A4C),
                          size: 18,
                        ),
                        SizedBox(width: 8),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Your Location',
                              style: TextStyle(
                                fontFamily: 'Inter',
                                fontSize: 10,
                                fontWeight: FontWeight.w500,
                                color: Color(0xFF8F8F8F),
                              ),
                            ),
                            SizedBox(height: 2),
                            Text(
                              'Coimbatore',
                              style: TextStyle(
                                fontFamily: 'Inter',
                                fontSize: 13,
                                fontWeight: FontWeight.w700,
                                color: Colors.black,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Center(
                      child: GestureDetector(
                        onTapDown: (_) => _startHold(),
                        onTapUp: (_) => _cancelHold(),
                        onTapCancel: _cancelHold,
                        child: Container(
                          height: 200,
                          width: 200,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            gradient: const RadialGradient(
                              colors: [
                                Color(0xFFDC3A5C), // Center: Dark Red
                                Color(0xFFF87175), // Middle: Medium Pink-Red
                                Color(0xFFFFECEB), // Edge: Light Pink
                              ],
                              radius: 0.85,
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: const Color(0xFFDC3A4C).withValues(alpha: 0.25),
                                blurRadius: 24,
                                offset: const Offset(0, 8),
                              ),
                            ],
                          ),
                          child: Center(
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Text(
                                  'SOS',
                                  style: TextStyle(
                                    fontFamily: 'Inter',
                                    fontSize: 38,
                                    fontWeight: FontWeight.w700,
                                    color: Colors.white,
                                  ),
                                ),
                                const SizedBox(height: 12),
                                Text(
                                  _isHolding
                                      ? 'Hold for 3 seconds'
                                      : 'Press 3 for second',
                                  textAlign: TextAlign.center,
                                  style: const TextStyle(
                                    fontFamily: 'Inter',
                                    fontSize: 14,
                                    fontWeight: FontWeight.w500,
                                    color: Colors.white,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 25),
                    const Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        'Whats your emergency?',
                        style: TextStyle(
                          fontFamily: 'Inter',
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                          color: Colors.black,
                        ),
                      ),
                    ),
                    const SizedBox(height: 18),
                    Wrap(
                      spacing: 12,
                      runSpacing: 12,
                      children: const [
                        _EmergencyChip(
                          label: 'Medical',
                          icon: Icons.medical_services,
                          backgroundColor: Color(0xFFEFF6FF),
                          iconColor: Color(0xFF2563EB),
                        ),
                        _EmergencyChip(
                          label: 'Fire',
                          icon: Icons.local_fire_department,
                          backgroundColor: Color(0xFFFFECEB),
                          iconColor: Color(0xFFEF4444),
                        ),
                        _EmergencyChip(
                          label: 'Natural disaster',
                          icon: Icons.cloud,
                          backgroundColor: Color(0xFFEFF6EE),
                          iconColor: Color(0xFF16A34A),
                        ),
                        _EmergencyChip(
                          label: 'Accident',
                          icon: Icons.car_crash_outlined,
                          backgroundColor: Color(0xFFF3F4F6),
                          iconColor: Color(0xFF4B5563),
                        ),
                        _EmergencyChip(
                          label: 'Violence',
                          icon: Icons.report,
                          backgroundColor: Color(0xFFFEE2E2),
                          iconColor: Color(0xFFB91C1C),
                        ),
                        _EmergencyChip(
                          label: 'Rescue',
                          icon: Icons.support_agent,
                          backgroundColor: Color(0xFFFFF7ED),
                          iconColor: Color(0xFFEA580C),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton.icon(
                  onPressed: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) => const EmergencyContactPage(),
                      ),
                    );
                  },
                  icon: const Icon(
                    Icons.person_search,
                    size: 22,
                    color: Colors.white,
                  ),
                  label: const Text(
                    'Contact',
                    style: TextStyle(
                      fontFamily: 'Inter',
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFDC3A4C),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(28),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
      bottomNavigationBar: BottomNavBarWidget(
        currentIndex: -1,
        onTap: (index) {
          final CaptainBottomNavController navController = Get.put(CaptainBottomNavController());
          navController.changeTab(index);
          if (Navigator.of(context).canPop()) {
            Navigator.of(context).pop();
          } else {
            Get.offAll(() => const CustomBottomNavBar());
          }
        },
      ),
    );
  }
}

class _EmergencyChip extends StatelessWidget {
  final String label;
  final IconData icon;
  final Color backgroundColor;
  final Color iconColor;

  const _EmergencyChip({
    required this.label,
    required this.icon,
    required this.backgroundColor,
    required this.iconColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 9),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 30,
            height: 30,
            decoration: BoxDecoration(
              color: backgroundColor,
              shape: BoxShape.circle,
            ),
            child: Icon(icon, size: 16, color: iconColor),
          ),
          const SizedBox(width: 10),
          Text(
            label,
            style: const TextStyle(
              fontFamily: 'Inter',
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: Colors.black87,
            ),
          ),
        ],
      ),
    );
  }
}
