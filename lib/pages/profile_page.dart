import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pnongki/controller/profile_controller.dart';
import 'package:pnongki/routes/route_name.dart';
import 'package:pnongki/utilities/color.dart';
import 'package:pnongki/widgets/tambah_tempat_sheet.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    final ProfileController ctrl = Get.put(ProfileController());
    final canPop = Navigator.canPop(context);

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(24, 18, 24, 0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        if (canPop) ...[
                          GestureDetector(
                            onTap: () => Get.back(),
                            child: Container(
                              padding: const EdgeInsets.all(8),
                              margin: const EdgeInsets.only(right: 12),
                              decoration: BoxDecoration(
                                color: AppColor.surface,
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(color: AppColor.border),
                              ),
                              child: const Icon(
                                Icons.arrow_back_rounded,
                                size: 20,
                                color: AppColor.textPrimary,
                              ),
                            ),
                          ),
                        ],
                        const Text(
                          'Profil Akun',
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.w800,
                            letterSpacing: -0.5,
                            color: AppColor.textPrimary,
                          ),
                        ),
                      ],
                    ),
                    GestureDetector(
                      onTap: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Halaman Pengaturan Akun')),
                        );
                      },
                      child: Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(color: AppColor.border),
                          boxShadow: [
                            BoxShadow(
                              color: AppColor.shadow.withValues(alpha: 0.06),
                              blurRadius: 10,
                              offset: const Offset(0, 3),
                            ),
                          ],
                        ),
                        child: const Icon(
                          Icons.settings_outlined,
                          size: 20,
                          color: AppColor.textPrimary,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Obx(() {
                  final userName = ctrl.user['name'] as String? ?? '';
                  final userEmail = ctrl.user['email'] as String? ?? '';
                  final userStatus = ctrl.user['status'] as String? ?? '';
                  final userBio = ctrl.user['bio'] as String? ?? '';
                  final visited = ctrl.user['visitedSpots'] ?? 0;
                  final saved = ctrl.user['savedFavorites'] ?? 0;
                  final reviews = ctrl.user['reviewsCount'] ?? 0;

                  return Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(22),
                      border: Border.all(color: AppColor.border),
                      boxShadow: [
                        BoxShadow(
                          color: AppColor.shadow.withValues(alpha: 0.08),
                          blurRadius: 20,
                          offset: const Offset(0, 6),
                          spreadRadius: 0,
                        ),
                        BoxShadow(
                          color: AppColor.shadow.withValues(alpha: 0.02),
                          blurRadius: 4,
                          offset: const Offset(0, 1),
                          spreadRadius: 0,
                        ),
                      ],
                    ),
                    child: Column(
                      children: [
                        Row(
                          children: [
                            ctrl.buildAvatarWidget(size: 68, iconSize: 34),
                            const SizedBox(width: 16),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      Flexible(
                                        child: Text(
                                          userName,
                                          style: const TextStyle(
                                            fontSize: 18,
                                            fontWeight: FontWeight.w800,
                                            color: AppColor.textPrimary,
                                          ),
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ),
                                      const SizedBox(width: 4),
                                      const Icon(
                                        Icons.verified_rounded,
                                        size: 16,
                                        color: AppColor.primary,
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    userEmail,
                                    style: const TextStyle(
                                      fontSize: 12,
                                      color: AppColor.textSecondary,
                                    ),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  const SizedBox(height: 8),
                                  Row(
                                    children: [
                                      Container(
                                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                        decoration: BoxDecoration(
                                          color: AppColor.surfaceLight,
                                          borderRadius: BorderRadius.circular(12),
                                          border: Border.all(
                                            color: AppColor.border,
                                            width: 1,
                                          ),
                                        ),
                                        child: Row(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            const Icon(
                                              Icons.workspace_premium_rounded,
                                              size: 13,
                                              color: AppColor.primary,
                                            ),
                                            const SizedBox(width: 4),
                                            Text(
                                              userStatus,
                                              style: const TextStyle(
                                                fontSize: 11,
                                                fontWeight: FontWeight.w700,
                                                color: AppColor.primary,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      const SizedBox(width: 8),
                                      GestureDetector(
                                        onTap: () => Get.toNamed(RouteName.editProfilePage),
                                        child: Container(
                                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                          decoration: BoxDecoration(
                                            color: AppColor.surfaceLight,
                                            borderRadius: BorderRadius.circular(10),
                                            border: Border.all(color: AppColor.border),
                                          ),
                                          child: Row(
                                            mainAxisSize: MainAxisSize.min,
                                            children: const [
                                              Icon(Icons.edit_outlined, size: 12, color: AppColor.textDark),
                                              SizedBox(width: 3),
                                              Text(
                                                'Edit',
                                                style: TextStyle(
                                                  fontSize: 11,
                                                  fontWeight: FontWeight.w700,
                                                  color: AppColor.textDark,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        if (userBio.isNotEmpty) ...[
                          const SizedBox(height: 14),
                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
                            decoration: BoxDecoration(
                              color: AppColor.surface,
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(color: AppColor.surfaceLight),
                            ),
                            child: Text(
                              userBio,
                              style: const TextStyle(
                                fontSize: 12,
                                color: AppColor.textDark,
                                fontStyle: FontStyle.italic,
                                height: 1.35,
                              ),
                            ),
                          ),
                        ],
                        const SizedBox(height: 18),
                        const Divider(height: 1, color: AppColor.surfaceLight),
                        const SizedBox(height: 16),

                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            _buildStatItem('$visited', 'Dikunjungi'),
                            Container(width: 1, height: 28, color: AppColor.surfaceLight),
                            _buildStatItem('$saved', 'Disimpan'),
                            Container(width: 1, height: 28, color: AppColor.surfaceLight),
                            _buildStatItem('$reviews', 'Ulasan'),
                          ],
                        ),
                      ],
                    ),
                  );
                }),
              ),

              const SizedBox(height: 22),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: const Text(
                  'Aktivitas & Favorit',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w800,
                    color: AppColor.textSecondary,
                    letterSpacing: 0.3,
                  ),
                ),
              ),
              const SizedBox(height: 10),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: AppColor.border),
                    boxShadow: [
                      BoxShadow(
                        color: AppColor.shadow.withValues(alpha: 0.06),
                        blurRadius: 14,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      _buildMenuItem(
                        icon: Icons.bookmark_rounded,
                        iconColor: AppColor.secondary,
                        iconBg: AppColor.secondaryLight,
                        title: 'Spot Tersimpan (Bookmark)',
                        subtitle: 'Daftar kafe yang kamu tandai',
                        onTap: () => Get.toNamed(RouteName.bookmarkPage),
                      ),
                      const Divider(height: 1, indent: 64, color: AppColor.surfaceLight),
                      _buildMenuItem(
                        icon: Icons.history_rounded,
                        iconColor: AppColor.primary,
                        iconBg: AppColor.surfaceGreen,
                        title: 'Riwayat Kunjungan',
                        subtitle: '28 tempat pernah didatangi',
                        onTap: () {},
                      ),
                      const Divider(height: 1, indent: 64, color: AppColor.surfaceLight),
                      _buildMenuItem(
                        icon: Icons.rate_review_rounded,
                        iconColor: AppColor.info,
                        iconBg: AppColor.infoLight,
                        title: 'Ulasan & Foto Saya',
                        subtitle: 'Kelola ulasan komunitas yang pernah dibuat',
                        onTap: () => Get.toNamed(RouteName.feedsPage),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 22),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: const Text(
                  'Preferensi & Akun',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w800,
                    color: AppColor.textSecondary,
                    letterSpacing: 0.3,
                  ),
                ),
              ),
              const SizedBox(height: 10),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: AppColor.border),
                    boxShadow: [
                      BoxShadow(
                        color: AppColor.shadow.withValues(alpha: 0.06),
                        blurRadius: 14,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      _buildMenuItem(
                        icon: Icons.person_outline_rounded,
                        iconColor: AppColor.primary,
                        iconBg: AppColor.surfaceLight,
                        title: 'Edit Profil Saya',
                        subtitle: 'Ubah nama, status, foto & kontak',
                        onTap: () => Get.toNamed(RouteName.editProfilePage),
                      ),
                      const Divider(height: 1, indent: 64, color: AppColor.surfaceLight),
                      _buildMenuItem(
                        icon: Icons.notifications_none_rounded,
                        iconColor: AppColor.sky,
                        iconBg: AppColor.skyLight,
                        title: 'Semua Notifikasi',
                        subtitle: 'Lihat riwayat promo & kabar spot terbaru',
                        onTap: () => Get.toNamed(RouteName.notificationPage),
                      ),
                      const Divider(height: 1, indent: 64, color: AppColor.surfaceLight),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                        child: Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                color: AppColor.purpleLight,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: const Icon(
                                Icons.notifications_active_rounded,
                                color: AppColor.purple,
                                size: 20,
                              ),
                            ),
                            const SizedBox(width: 14),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: const [
                                  Text(
                                    'Notifikasi Rekomendasi',
                                    style: TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w700,
                                      color: AppColor.textPrimary,
                                    ),
                                  ),
                                  SizedBox(height: 2),
                                  Text(
                                    'Kabar promo kafe & spot baru Bandung',
                                    style: TextStyle(
                                      fontSize: 11.5,
                                      color: AppColor.textSecondary,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Obx(
                              () => Switch.adaptive(
                                value: ctrl.notificationEnabled.value,
                                activeTrackColor: AppColor.primary,
                                onChanged: (val) => ctrl.toggleNotification(val),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const Divider(height: 1, indent: 64, color: AppColor.surfaceLight),
                      _buildMenuItem(
                        icon: Icons.storefront_rounded,
                        iconColor: AppColor.primary,
                        iconBg: AppColor.surfaceLight,
                        title: 'Daftarkan Usaha (Mitra)',
                        subtitle: 'Punya kafe? Promosikan gratis di pNongki',
                        onTap: () => TambahTempatSheet.show(context),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 22),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: GestureDetector(
                  onTap: () => ctrl.showLogoutDialog(context),
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: AppColor.dangerLight),
                      boxShadow: [
                        BoxShadow(
                          color: AppColor.danger.withValues(alpha: 0.06),
                          blurRadius: 10,
                          offset: const Offset(0, 3),
                        ),
                      ],
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: const [
                        Icon(
                          Icons.logout_rounded,
                          color: AppColor.danger,
                          size: 20,
                        ),
                        SizedBox(width: 8),
                        Text(
                          'Keluar Akun',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w800,
                            color: AppColor.danger,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 34),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStatItem(String value, String label) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w800,
            color: AppColor.textPrimary,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          label,
          style: const TextStyle(
            fontSize: 11.5,
            fontWeight: FontWeight.w500,
            color: AppColor.textSecondary,
          ),
        ),
      ],
    );
  }

  Widget _buildMenuItem({
    required IconData icon,
    required Color iconColor,
    required Color iconBg,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 13),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: iconBg,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: iconColor, size: 20),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      color: AppColor.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: const TextStyle(
                      fontSize: 11.5,
                      color: AppColor.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
            const Icon(
              Icons.chevron_right_rounded,
              color: AppColor.borderLight,
              size: 22,
            ),
          ],
        ),
      ),
    );
  }
}
