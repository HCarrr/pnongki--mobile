import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pnongki/controller/main_controller.dart';
import 'package:pnongki/pages/feeds_page.dart';
import 'package:pnongki/pages/home_page.dart';
import 'package:pnongki/pages/profile_page.dart';
import 'package:pnongki/utilities/color.dart';

class MainPage extends StatelessWidget {
  const MainPage({super.key});

  static const List<Widget> _pages = [
    HomePage(),
    FeedsPage(),
    ProfilePage(),
  ];

  @override
  Widget build(BuildContext context) {
    final MainController controller = Get.put(MainController());

    return Scaffold(
      backgroundColor: Colors.white,
      body: Obx(
        () => IndexedStack(
          index: controller.selectedIndex.value,
          children: _pages,
        ),
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          border: const Border(
            top: BorderSide(
              color: AppColor.surfaceLight,
              width: 1,
            ),
          ),
          boxShadow: [
            BoxShadow(
              color: AppColor.shadow.withValues(alpha: 0.08),
              blurRadius: 24,
              offset: const Offset(0, -6),
              spreadRadius: 0,
            ),
          ],
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
            child: Obx(
              () => Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _buildNavItem(controller, 0, Icons.home_rounded, Icons.home_outlined, 'Home'),
                  _buildNavItem(controller, 1, Icons.forum_rounded, Icons.forum_outlined, 'Feeds'),
                  _buildNavItem(controller, 2, Icons.person_rounded, Icons.person_outline_rounded, 'Profil'),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem(MainController controller, int index, IconData activeIcon, IconData inactiveIcon, String label) {
    final isSelected = controller.selectedIndex.value == index;
    return GestureDetector(
      onTap: () => controller.changeTab(index),
      behavior: HitTestBehavior.opaque,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeInOut,
        padding: EdgeInsets.symmetric(
          horizontal: isSelected ? 18 : 12,
          vertical: 9,
        ),
        decoration: BoxDecoration(
          color: isSelected ? AppColor.primary : Colors.transparent,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              isSelected ? activeIcon : inactiveIcon,
              size: 24,
              color: isSelected ? Colors.white : AppColor.textMuted,
            ),
            if (isSelected) ...[
              const SizedBox(width: 8),
              Text(
                label,
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w800,
                  color: Colors.white,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
