import 'package:delivery_partner/helper.dart/app_theme.dart';
import 'package:delivery_partner/view/captain_login/onboarding_screen/view/login_screen.dart'
    as captain_login;
import 'package:delivery_partner/view/Support_agent_login/onboarding_screen/view/login_screen.dart'
    as support_login;
import 'package:delivery_partner/view/agent_login/onboarding_screen/view/login_screen.dart'
    as agent_login;
import 'package:delivery_partner/view/captain_login/about/view/about_page.dart';
import 'package:delivery_partner/view/captain_login/profile/view/profile_page.dart'
    as captain_profile;
import 'package:delivery_partner/view/Support_agent_login/profile/view/profile_page.dart'
    as support_profile;
import 'package:delivery_partner/view/captain_login/sos/view/sos_page.dart'
    as captain_sos;
import 'package:delivery_partner/view/Support_agent_login/sos/view/sos_page.dart'
    as support_sos;
import 'package:delivery_partner/view/agent_login/profile/view/profile_page.dart'
    as agent_profile;
import 'package:delivery_partner/view/agent_login/sos/view/sos_page.dart'
    as agent_sos;
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final bool isSupportAgent;
  final bool isAgent;

  const CustomAppBar({
    super.key,
    this.isSupportAgent = false,
    this.isAgent = false,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      automaticallyImplyLeading: false,
      elevation: 0,
      backgroundColor: Colors.white,
      shape: const Border(
        bottom: BorderSide(color: Color(0xFFE5E5E5), width: 0.8),
      ),
      toolbarHeight: preferredSize.height,
      titleSpacing: 0,
      title: Row(
        children: [
          const SizedBox(width: 15),
          Image.asset('assets/images/logo.png', height: 30),
        ],
      ),
      actions: [
        Padding(
          padding: const EdgeInsets.only(right: 16),
          child: Builder(
            builder: (innerContext) {
              return InkWell(
                onTap: () => _showHamburgerMenu(innerContext),
                borderRadius: BorderRadius.circular(14),
                child: Container(
                  height: 38,
                  width: 40,
                  decoration: BoxDecoration(
                    color: AppTheme.primaryDark,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Icon(Icons.menu, color: Colors.white, size: 24),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Future<void> _showHamburgerMenu(BuildContext context) async {
    final RenderBox button = context.findRenderObject() as RenderBox;
    final OverlayState overlayState = Overlay.of(context);
    final RenderBox overlay =
        overlayState.context.findRenderObject() as RenderBox;
    final Offset buttonPosition = button.localToGlobal(
      Offset.zero,
      ancestor: overlay,
    );
    final BuildContext safeContext = context;

    final selected = await showMenu<String>(
      context: context,
      position: RelativeRect.fromLTRB(
        buttonPosition.dx,
        buttonPosition.dy + button.size.height + 8,
        overlay.size.width - buttonPosition.dx - button.size.width,
        overlay.size.height - buttonPosition.dy - button.size.height - 8,
      ),
      color: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      elevation: 8,
      items: [
        _buildMenuItem(Icons.person_outline, 'My Profile', 'profile'),
        _buildMenuItem(Icons.info_outline, 'About', 'about'),
        _buildMenuItem(
          Icons.description_outlined,
          'Terms & Conditions',
          'terms',
        ),
        _buildMenuItem(Icons.sos_outlined, 'SOS', 'sos'),
        _buildMenuItem(Icons.logout, 'Logout', 'logout'),
      ],
    );

    if (selected != null) {
      // ignore: use_build_context_synchronously
      _handleMenuSelection(safeContext, selected);
    }
  }

  PopupMenuItem<String> _buildMenuItem(
    IconData icon,
    String label,
    String value,
  ) {
    return PopupMenuItem<String>(
      value: value,
      height: 52,
      child: Row(
        children: [
          Icon(icon, color: const Color(0xFF4A4A4A), size: 20),
          const SizedBox(width: 12),
          Text(
            label,
            style: const TextStyle(
              fontFamily: 'Inter',
              fontSize: 15,
              fontWeight: FontWeight.w500,
              color: Color(0xFF393939),
            ),
          ),
        ],
      ),
    );
  }

  void _handleMenuSelection(BuildContext context, String value) {
    switch (value) {
      case 'profile':
        if (isSupportAgent) {
          Get.to(() => const support_profile.ProfilePage());
        } else if (isAgent) {
          Get.to(() => const agent_profile.ProfilePage());
        } else {
          Get.to(() => const captain_profile.ProfilePage());
        }
        break;

      case 'about':
        Get.to(() => const AboutScreen());
        break;

      case 'terms':
        Get.to(
          () => const _PlaceholderPage(
            title: 'Terms & Conditions',
            content: 'Terms and conditions content will appear here.',
          ),
        );
        break;

      case 'sos':
        if (isSupportAgent) {
          Get.to(() => const support_sos.SOSPage());
        } else if (isAgent) {
          Get.to(() => const agent_sos.SOSPage());
        } else {
          Get.to(() => const captain_sos.SOSPage());
        }
        break;

      case 'logout':
        _showLogoutConfirmation(context);
        break;
    }
  }

  Future<void> _showLogoutConfirmation(BuildContext context) async {
    final shouldLogout = await showDialog<bool>(
      context: context,
      barrierDismissible: true,
      builder: (dialogContext) {
        return Dialog(
          backgroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(24),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 28),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Image.asset(
                  'assets/images/logout.png',
                  width: 285,
                  height: 133,
                  fit: BoxFit.contain,
                ),
                const SizedBox(height: 18),
                Container(
                  width: 62,
                  height: 62,
                  decoration: const BoxDecoration(
                    color: Color(0xFFFFEEF0),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.logout,
                    size: 28,
                    color: Color(0xFFDC3A4C),
                  ),
                ),
                const SizedBox(height: 24),
                const Text(
                  'Are you sure?',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 24,
                    fontWeight: FontWeight.w700,
                    color: Colors.black,
                  ),
                ),
                const SizedBox(height: 12),
                const Text(
                  'You will be signed out of your account.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: Color(0xFF6B7280),
                  ),
                ),
                const SizedBox(height: 24),
                SizedBox(
                  width: double.infinity,
                  height: 52,
                  child: ElevatedButton(
                    onPressed: () => Navigator.of(dialogContext).pop(true),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFDC3A4C),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    child: const Text(
                      'Logout',
                      style: TextStyle(
                        fontFamily: 'Inter',
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  height: 52,
                  child: OutlinedButton(
                    onPressed: () => Navigator.of(dialogContext).pop(false),
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(color: Color(0xFFE5E5E5)),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    child: const Text(
                      'Cancel',
                      style: TextStyle(
                        fontFamily: 'Inter',
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: Colors.black,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );

    if (shouldLogout == true) {
      if (isSupportAgent) {
        Get.offAll(() => const support_login.LoginScreen());
      } else if (isAgent) {
        Get.offAll(() => const agent_login.LoginScreen());
      } else {
        Get.offAll(() => captain_login.LoginScreen(isAgent: false));
      }
    }
  }

  @override
  Size get preferredSize => const Size.fromHeight(72);
}

class _PlaceholderPage extends StatelessWidget {
  final String title;
  final String content;

  const _PlaceholderPage({required this.title, required this.content});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Text(
            content,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 16),
          ),
        ),
      ),
    );
  }
}

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F7F7),
      appBar: const CustomAppBar(),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
        child: Column(
          children: [
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(28),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.08),
                    blurRadius: 24,
                    offset: const Offset(0, 12),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Stack(
                    children: [
                      ClipRRect(
                        borderRadius: const BorderRadius.vertical(
                          top: Radius.circular(28),
                        ),
                        child: Image.asset(
                          'assets/images/about_banner.png',
                          width: double.infinity,
                          height: 180,
                          fit: BoxFit.cover,
                        ),
                      ),
                      Positioned(
                        top: 16,
                        right: 16,
                        child: GestureDetector(
                          onTap: () => Navigator.of(context).maybePop(),
                          child: Container(
                            width: 36,
                            height: 36,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: const Icon(
                              Icons.close,
                              color: Color(0xFFDC3A4C),
                              size: 20,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  Center(
                    child: Container(
                      width: 64,
                      height: 64,
                      decoration: const BoxDecoration(
                        color: Color(0xFFDC3A4C),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.local_shipping_outlined,
                        color: Colors.white,
                        size: 32,
                      ),
                    ),
                  ),
                  const SizedBox(height: 18),
                  const Center(
                    child: Text(
                      'About Redtruq',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontFamily: 'Inter',
                        fontSize: 28,
                        fontWeight: FontWeight.w700,
                        color: Colors.black,
                      ),
                    ),
                  ),
                  const SizedBox(height: 14),
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 24),
                    child: Text(
                      'Redtruq provides high-performance trucks with real-time tracking, optimized routing, and reliable on-time delivery. Designed for long distance logistics with maximum efficiency.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontFamily: 'Inter',
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: Color(0xFF6B7280),
                        height: 1.7,
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: const [
                        _StatusStep(
                          label: 'Pickup',
                          icon: Icons.location_on_outlined,
                          isActive: false,
                        ),
                        _StatusStep(
                          label: 'Driver Assigned',
                          icon: Icons.person_outline,
                          isActive: false,
                        ),
                        _StatusStep(
                          label: 'In Transit',
                          icon: Icons.local_shipping_outlined,
                          isActive: true,
                        ),
                        _StatusStep(
                          label: 'Delivered',
                          icon: Icons.check_circle_outline,
                          isActive: false,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                ],
              ),
            ),
            const SizedBox(height: 24),
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(28),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.06),
                    blurRadius: 24,
                    offset: const Offset(0, 12),
                  ),
                ],
              ),
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Text(
                    'Why Choose Us',
                    style: TextStyle(
                      fontFamily: 'Inter',
                      fontSize: 22,
                      fontWeight: FontWeight.w700,
                      color: Colors.black,
                    ),
                  ),
                  const SizedBox(height: 18),
                  Wrap(
                    spacing: 16,
                    runSpacing: 16,
                    children: const [
                      _FeatureCard(
                        title: 'Fast Pickup',
                        subtitle: 'Under 30-min collection in key cities.',
                        icon: Icons.flash_on_outlined,
                      ),
                      _FeatureCard(
                        title: 'Live Tracking',
                        subtitle: 'Real-time GPS updates for every mile.',
                        icon: Icons.location_searching,
                      ),
                      _FeatureCard(
                        title: 'Safe & Secure',
                        subtitle: 'Multi-layer insurance and tamper-proof.',
                        icon: Icons.shield_outlined,
                      ),
                      _FeatureCard(
                        title: 'Reliable Delivery',
                        subtitle: 'Trusted by thousands of businesses daily.',
                        icon: Icons.verified_outlined,
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(28),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.06),
                    blurRadius: 24,
                    offset: const Offset(0, 12),
                  ),
                ],
              ),
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 28),
              child: Column(
                children: [
                  const Text(
                    'Support That Never Sleeps',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontFamily: 'Inter',
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                      color: Colors.black,
                    ),
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'Need help? Our concierge team is available 24/7.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontFamily: 'Inter',
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: Color(0xFF6B7280),
                    ),
                  ),
                  const SizedBox(height: 24),
                  SizedBox(
                    width: double.infinity,
                    height: 52,
                    child: ElevatedButton.icon(
                      onPressed: () {},
                      icon: const Icon(Icons.phone, size: 20),
                      label: const Text(
                        '+91 90000 90000',
                        style: TextStyle(
                          fontFamily: 'Inter',
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                        ),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFDC3A4C),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              'Privacy Policy   ·   Terms of Service',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontFamily: 'Inter',
                fontSize: 12,
                fontWeight: FontWeight.w500,
                color: Color(0xFF6B7280),
              ),
            ),
            const SizedBox(height: 10),
            const Text(
              '© 2026 Redtruq Logistics Platform. All rights reserved. ISO 27001 Certified.',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontFamily: 'Inter',
                fontSize: 12,
                fontWeight: FontWeight.w500,
                color: Color(0xFF9CA3AF),
              ),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}

class _StatusStep extends StatelessWidget {
  final String label;
  final IconData icon;
  final bool isActive;

  const _StatusStep({
    required this.label,
    required this.icon,
    required this.isActive,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        children: [
          Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(
              color: isActive
                  ? const Color(0xFFDC3A4C)
                  : const Color(0xFFF7F7F7),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: isActive
                    ? const Color(0xFFDC3A4C)
                    : const Color(0xFFE5E5E5),
              ),
            ),
            child: Icon(
              icon,
              color: isActive ? Colors.white : const Color(0xFF4B5563),
              size: 26,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            label,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontFamily: 'Inter',
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: isActive
                  ? const Color(0xFFDC3A4C)
                  : const Color(0xFF6B7280),
            ),
          ),
        ],
      ),
    );
  }
}

class _FeatureCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;

  const _FeatureCard({
    required this.title,
    required this.subtitle,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: (MediaQuery.of(context).size.width - 72) / 2,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: const Color(0xFFF8F4F4),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: const Color(0xFFF2E6E8)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 42,
              height: 42,
              decoration: const BoxDecoration(
                color: Color(0xFFFEE8EA),
                borderRadius: BorderRadius.all(Radius.circular(14)),
              ),
              child: Icon(icon, color: const Color(0xFFDC3A4C), size: 22),
            ),
            const SizedBox(height: 14),
            Text(
              title,
              style: const TextStyle(
                fontFamily: 'Inter',
                fontSize: 15,
                fontWeight: FontWeight.w700,
                color: Colors.black,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              subtitle,
              style: const TextStyle(
                fontFamily: 'Inter',
                fontSize: 12,
                fontWeight: FontWeight.w500,
                color: Color(0xFF6B7280),
                height: 1.5,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
