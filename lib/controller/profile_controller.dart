import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pnongki/utilities/color.dart';

class ProfileController extends GetxController {
  final RxBool notificationEnabled = true.obs;

  final RxMap<String, dynamic> user = <String, dynamic>{
    'name': 'Ilham TioLoyo',
    'email': 'ilhamTioLoyo@gmail.com',
    'status': 'Food & Cafe Enthusiast',
    'phone': '0812-3456-7890',
    'campus': 'Telkom University Bandung',
    'bio': 'Pecinta kopi specialty & pemburu spot nugas cozy di Bandung.',
    'visitedSpots': 28,
    'savedFavorites': 14,
    'reviewsCount': 19,
  }.obs;

  void toggleNotification(bool val) {
    notificationEnabled.value = val;
  }

  void updateProfile({
    required String name,
    required String email,
    required String status,
    required String bio,
    required String phone,
    required String campus,
  }) {
    user['name'] = name.trim();
    user['email'] = email.trim();
    user['status'] = status.trim();
    user['bio'] = bio.trim();
    user['phone'] = phone.trim();
    user['campus'] = campus.trim();
    user.refresh();
  }

  Widget buildAvatarWidget({
    required double size,
    double? iconSize,
  }) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: AppColor.surfaceLight,
        shape: BoxShape.circle,
        border: Border.all(color: AppColor.border, width: 1.5),
      ),
      child: Center(
        child: Icon(
          Icons.person_rounded,
          color: AppColor.primary,
          size: iconSize ?? (size * 0.52),
        ),
      ),
    );
  }

  void showLogoutDialog(BuildContext context) {
    Get.dialog(
      AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Row(
          children: [
            Icon(Icons.logout_rounded, color: AppColor.danger, size: 24),
            SizedBox(width: 10),
            Text('Keluar Akun', style: TextStyle(fontWeight: FontWeight.w800, fontSize: 18)),
          ],
        ),
        content: const Text(
          'Apakah kamu yakin ingin keluar dari akun pNongki saat ini?',
          style: TextStyle(fontSize: 13, color: AppColor.textDark),
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: const Text('Batal', style: TextStyle(color: AppColor.textSecondary, fontWeight: FontWeight.w700)),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColor.danger,
              foregroundColor: AppColor.background,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
              elevation: 0,
            ),
            onPressed: () {
              Get.back();
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Berhasil keluar dari akun')),
              );
            },
            child: const Text('Keluar', style: TextStyle(fontWeight: FontWeight.w700)),
          ),
        ],
      ),
    );
  }
}
