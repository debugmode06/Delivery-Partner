import 'package:delivery_partner/view/agent_login/partner/view/partner_page.dart';
import 'package:delivery_partner/view/agent_login/home/view/homepage.dart';
import 'package:delivery_partner/view/agent_login/jobs/view/jobs_page.dart';
import 'package:delivery_partner/view/agent_login/tickets/view/tickets_page.dart';
import 'package:delivery_partner/view/agent_login/earnings/view/earnings_page.dart';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:delivery_partner/helper.dart/custom_app_bar.dart';

class AgentBottomNavController extends GetxController {
  static AgentBottomNavController get to => Get.find();

  final currentIndex = 0.obs;

  void changeTab(int index) {
    currentIndex.value = index;
  }
}

class CustomBottomNavBar extends StatefulWidget {
  const CustomBottomNavBar({super.key});

  @override
  State<CustomBottomNavBar> createState() => _CustomBottomNavBarState();
}

class _CustomBottomNavBarState extends State<CustomBottomNavBar> {
  final AgentBottomNavController _navController = Get.put(AgentBottomNavController());

  final List<Widget> _pages = [
    const Homepage(),
    const JobsPage(),
    const TicketsPage(),
    const EarningPage(),
    const PartnerPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Scaffold(
        appBar: const CustomAppBar(isAgent: true),
        backgroundColor: Colors.white,
        body: _pages[_navController.currentIndex.value],
        bottomNavigationBar: BottomNavBarWidget(
          currentIndex: _navController.currentIndex.value,
          onTap: _navController.changeTab,
        ),
      ),
    );
  }
}

class BottomNavBarWidget extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int>? onTap;

  const BottomNavBarWidget({super.key, required this.currentIndex, this.onTap});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 75,
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(color: Color(0xFFE5E5E5), width: 0.8)),
      ),
      child: SafeArea(
        top: false,
        child: Row(
          children: [
            Expanded(
              child: _buildNavItem(
                index: 0,
                icon: Icons.home_outlined,
                label: 'Home',
              ),
            ),
            Expanded(
              child: _buildNavItem(
                index: 1,
                icon: Icons.local_shipping_outlined,
                label: 'Jobs',
              ),
            ),
            Expanded(
              child: _buildNavItem(
                index: 2,
                icon: Icons.confirmation_num_outlined,
                label: 'Tickets',
              ),
            ),
            Expanded(
              child: _buildNavItem(
                index: 3,
                icon: Icons.attach_money,
                label: 'Earnings',
              ),
            ),
            Expanded(
              child: _buildNavItem(
                index: 4,
                icon: Icons.contact_support_outlined,
                label: 'Partners',
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNavItem({
    required int index,
    required IconData icon,
    required String label,
  }) {
    const selectedColor = Color(0xFFDC3A4C);
    const unselectedColor = Color(0xFF4A4A4A);

    final bool isSelected = currentIndex == index;

    return InkWell(
      onTap: onTap == null ? null : () => onTap!(index),
      splashColor: Colors.transparent,
      highlightColor: Colors.transparent,
      child: SizedBox(
        height: 75,
        child: Column(
          children: [
            const SizedBox(height: 12),
            Icon(
              icon,
              size: 28,
              color: isSelected ? selectedColor : unselectedColor,
            ),
            const SizedBox(height: 3),
            Text(
              label,
              style: TextStyle(
                fontFamily: 'Inter',
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: isSelected ? selectedColor : unselectedColor,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
