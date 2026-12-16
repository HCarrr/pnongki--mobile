import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pnongki/controller/profile_controller.dart';
import 'package:pnongki/utilities/color.dart';

class EditProfilePage extends StatelessWidget {
  const EditProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    final ProfileController ctrl = Get.find<ProfileController>();

    final nameController = TextEditingController(text: ctrl.user['name'] as String? ?? '');
    final emailController = TextEditingController(text: ctrl.user['email'] as String? ?? '');
    final statusController = TextEditingController(text: ctrl.user['status'] as String? ?? '');
    final bioController = TextEditingController(text: ctrl.user['bio'] as String? ?? '');
    final phoneController = TextEditingController(text: ctrl.user['phone'] as String? ?? '');
    final campusController = TextEditingController(text: ctrl.user['campus'] as String? ?? '');

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        leading: Padding(
          padding: const EdgeInsets.all(8.0),
          child: GestureDetector(
            onTap: () => Get.back(),
            child: Container(
              decoration: BoxDecoration(
                color: AppColor.surface,
                shape: BoxShape.circle,
                border: Border.all(color: AppColor.border),
              ),
              child: const Icon(Icons.arrow_back_rounded, color: AppColor.textPrimary, size: 19),
            ),
          ),
        ),
        title: const Text(
          'Edit Profil',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w800,
            color: AppColor.textPrimary,
          ),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Column(
                  children: [
                    ctrl.buildAvatarWidget(size: 88, iconSize: 44),
                    const SizedBox(height: 10),
                    Obx(
                      () => Text(
                        ctrl.user['name'] as String? ?? '',
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w800,
                          color: AppColor.textPrimary,
                        ),
                      ),
                    ),
                    const SizedBox(height: 2),
                    Obx(
                      () => Text(
                        ctrl.user['email'] as String? ?? '',
                        style: const TextStyle(
                          fontSize: 12,
                          color: AppColor.textSecondary,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),
              const Divider(height: 1, color: AppColor.surfaceLight),
              const SizedBox(height: 24),

              const Text(
                'Informasi Pribadi',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w800,
                  color: AppColor.textPrimary,
                ),
              ),
              const SizedBox(height: 16),

              _buildFormField(
                label: 'Nama Lengkap',
                controller: nameController,
                hintText: 'Masukkan nama lengkap kamu',
                icon: Icons.person_outline_rounded,
              ),

              const SizedBox(height: 16),

              _buildFormField(
                label: 'Email',
                controller: emailController,
                hintText: 'nama@email.com',
                icon: Icons.email_outlined,
                keyboardType: TextInputType.emailAddress,
              ),

              const SizedBox(height: 16),

              _buildFormField(
                label: 'Status / Minat Nongki',
                controller: statusController,
                hintText: 'Contoh: Food & Cafe Enthusiast',
                icon: Icons.workspace_premium_outlined,
              ),

              const SizedBox(height: 16),

              _buildFormField(
                label: 'Asal Kampus / Komunitas',
                controller: campusController,
                hintText: 'Contoh: Telkom University',
                icon: Icons.school_outlined,
              ),

              const SizedBox(height: 16),

              _buildFormField(
                label: 'Nomor WhatsApp / HP',
                controller: phoneController,
                hintText: '0812-xxxx-xxxx',
                icon: Icons.phone_outlined,
                keyboardType: TextInputType.phone,
              ),

              const SizedBox(height: 16),

              _buildFormField(
                label: 'Bio Profil',
                controller: bioController,
                hintText: 'Tuliskan sedikit tentang tempat nongkrong favoritmu...',
                icon: Icons.edit_note_rounded,
                maxLines: 3,
              ),

              const SizedBox(height: 32),

              SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColor.primary,
                    foregroundColor: Colors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  onPressed: () {
                    final name = nameController.text.trim();
                    final email = emailController.text.trim();

                    if (name.isEmpty) {
                      Get.snackbar(
                        'Peringatan',
                        'Nama lengkap tidak boleh kosong.',
                        snackPosition: SnackPosition.BOTTOM,
                        backgroundColor: AppColor.warningLight,
                        colorText: AppColor.warningText,
                      );
                      return;
                    }

                    if (email.isEmpty) {
                      Get.snackbar(
                        'Peringatan',
                        'Email tidak boleh kosong.',
                        snackPosition: SnackPosition.BOTTOM,
                        backgroundColor: AppColor.warningLight,
                        colorText: AppColor.warningText,
                      );
                      return;
                    }

                    ctrl.updateProfile(
                      name: name,
                      email: email,
                      status: statusController.text.trim().isEmpty
                          ? 'Food & Cafe Enthusiast'
                          : statusController.text.trim(),
                      bio: bioController.text.trim(),
                      phone: phoneController.text.trim(),
                      campus: campusController.text.trim(),
                    );

                    Get.back();

                    Get.snackbar(
                      'Berhasil',
                      'Profil kamu berhasil diperbarui!',
                      snackPosition: SnackPosition.BOTTOM,
                      backgroundColor: AppColor.surfaceLight,
                      colorText: AppColor.primary,
                      icon: const Icon(Icons.check_circle_rounded, color: AppColor.primary),
                      duration: const Duration(seconds: 3),
                    );
                  },
                  child: const Text(
                    'Simpan Perubahan',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFormField({
    required String label,
    required TextEditingController controller,
    required String hintText,
    required IconData icon,
    TextInputType keyboardType = TextInputType.text,
    int maxLines = 1,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w700,
            color: AppColor.textBody,
          ),
        ),
        const SizedBox(height: 7),
        TextFormField(
          controller: controller,
          keyboardType: keyboardType,
          maxLines: maxLines,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: AppColor.textPrimary,
          ),
          decoration: InputDecoration(
            hintText: hintText,
            hintStyle: const TextStyle(
              fontSize: 13.5,
              fontWeight: FontWeight.w400,
              color: AppColor.textMuted,
            ),
            prefixIcon: Icon(icon, size: 20, color: AppColor.textSecondary),
            filled: true,
            fillColor: AppColor.surface,
            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: const BorderSide(color: AppColor.border),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: const BorderSide(color: AppColor.primary, width: 1.5),
            ),
          ),
        ),
      ],
    );
  }
}
