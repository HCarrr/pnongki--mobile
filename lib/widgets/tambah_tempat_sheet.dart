import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pnongki/services/api_service.dart';
import 'package:pnongki/utilities/color.dart';

class TambahTempatSheet extends StatelessWidget {
  const TambahTempatSheet({super.key});

  static void show(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) => const TambahTempatSheet(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final namaTempatController = TextEditingController();
    final alamatController = TextEditingController();
    final waController = TextEditingController();
    final RxString kategoriPilihan = 'Coffee Shop'.obs;
    final RxBool isSubmitting = false.obs;

    final List<String> daftarKategori = const [
      'Coffee Shop',
      'Co-Working',
      'Warmindo',
      'Rooftop',
      'Hidden Gem',
    ];

    return Container(
      padding: EdgeInsets.only(
        top: 20,
        left: 24,
        right: 24,
        bottom: MediaQuery.of(context).viewInsets.bottom + 28,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
        boxShadow: [
          BoxShadow(
            color: AppColor.shadow.withValues(alpha: 0.15),
            blurRadius: 30,
            offset: const Offset(0, -6),
          ),
        ],
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 44,
                height: 4.5,
                decoration: BoxDecoration(
                  color: AppColor.borderLight,
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
            const SizedBox(height: 18),

            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: AppColor.surfaceLight,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: AppColor.border),
                  ),
                  child: const Icon(
                    Icons.storefront_rounded,
                    color: AppColor.primary,
                    size: 24,
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text(
                        'Daftarkan Tempat Usaha',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w800,
                          color: AppColor.textPrimary,
                        ),
                      ),
                      SizedBox(height: 2),
                      Text(
                        'Gratis tanpa biaya pendaftaran!',
                        style: TextStyle(
                          fontSize: 12,
                          color: AppColor.primary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),

            const Text(
              'Nama Tempat / Kafe',
              style: TextStyle(
                fontSize: 12.5,
                fontWeight: FontWeight.w700,
                color: AppColor.textBody,
              ),
            ),
            const SizedBox(height: 6),
            TextField(
              controller: namaTempatController,
              decoration: InputDecoration(
                hintText: 'Contoh: Kopi Ruang Teduh',
                hintStyle: const TextStyle(fontSize: 13, color: AppColor.textMuted),
                filled: true,
                fillColor: AppColor.surface,
                contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(color: AppColor.border),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(color: AppColor.border),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(color: AppColor.primary, width: 1.5),
                ),
              ),
            ),
            const SizedBox(height: 14),

            const Text(
              'Kategori Tempat',
              style: TextStyle(
                fontSize: 12.5,
                fontWeight: FontWeight.w700,
                color: AppColor.textBody,
              ),
            ),
            const SizedBox(height: 8),
            Obx(
              () => Wrap(
                spacing: 8,
                runSpacing: 8,
                children: daftarKategori.map((kat) {
                  final isSelected = kategoriPilihan.value == kat;
                  return ChoiceChip(
                    label: Text(kat),
                    selected: isSelected,
                    checkmarkColor: Colors.white,
                    materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    onSelected: (selected) {
                      if (selected) {
                        kategoriPilihan.value = kat;
                      }
                    },
                    labelStyle: TextStyle(
                      fontSize: 12,
                      fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                      color: isSelected ? Colors.white : AppColor.textDark,
                    ),
                    selectedColor: AppColor.primary,
                    backgroundColor: AppColor.surfaceLight,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                      side: BorderSide(
                        color: isSelected ? AppColor.primary : AppColor.border,
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),
            const SizedBox(height: 14),

            const Text(
              'Alamat Lengkap & Kota',
              style: TextStyle(
                fontSize: 12.5,
                fontWeight: FontWeight.w700,
                color: AppColor.textBody,
              ),
            ),
            const SizedBox(height: 6),
            TextField(
              controller: alamatController,
              decoration: InputDecoration(
                hintText: 'Jl. Surya Sumantri No. 45, Bandung',
                hintStyle: const TextStyle(fontSize: 13, color: AppColor.textMuted),
                filled: true,
                fillColor: AppColor.surface,
                contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(color: AppColor.border),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(color: AppColor.border),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(color: AppColor.primary, width: 1.5),
                ),
              ),
            ),
            const SizedBox(height: 14),

            const Text(
              'Nomor WhatsApp Pengelola',
              style: TextStyle(
                fontSize: 12.5,
                fontWeight: FontWeight.w700,
                color: AppColor.textBody,
              ),
            ),
            const SizedBox(height: 6),
            TextField(
              controller: waController,
              keyboardType: TextInputType.phone,
              decoration: InputDecoration(
                hintText: '081234567890',
                hintStyle: const TextStyle(fontSize: 13, color: AppColor.textMuted),
                filled: true,
                fillColor: AppColor.surface,
                contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(color: AppColor.border),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(color: AppColor.border),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(color: AppColor.primary, width: 1.5),
                ),
              ),
            ),
            const SizedBox(height: 22),

            SizedBox(
              width: double.infinity,
              height: 48,
              child: Obx(
                () => ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColor.primary,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                    elevation: 0,
                  ),
                  onPressed: isSubmitting.value
                      ? null
                      : () async {
                          final namaTempat = namaTempatController.text.trim();
                          final alamat = alamatController.text.trim();
                          final wa = waController.text.trim();
                          if (namaTempat.isEmpty || alamat.isEmpty || wa.isEmpty) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('Lengkapi nama tempat, alamat, dan nomor WhatsApp!'),
                                backgroundColor: AppColor.danger,
                              ),
                            );
                            return;
                          }

                          isSubmitting.value = true;
                          try {
                            await ApiService.post('/partners', {
                              'placeName': namaTempat,
                              'category': kategoriPilihan.value,
                              'address': alamat,
                              'whatsapp': wa,
                            });

                            if (context.mounted) {
                              Navigator.pop(context);
                            }
                            Get.dialog(
                              AlertDialog(
                                shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(20)),
                                title: const Row(
                                  children: [
                                    Icon(Icons.check_circle_rounded,
                                        color: AppColor.primary, size: 28),
                                    SizedBox(width: 10),
                                    Text(
                                      'Pendaftaran Diterima!',
                                      style: TextStyle(
                                          fontSize: 18, fontWeight: FontWeight.w800),
                                    ),
                                  ],
                                ),
                                content: Text(
                                  'Terima kasih telah mendaftarkan "$namaTempat". Pengajuan sudah masuk ke panel admin pNongki dan tim kurator akan menghubungi nomor WhatsApp Anda.',
                                  style: const TextStyle(
                                      fontSize: 13,
                                      height: 1.45,
                                      color: AppColor.textDark),
                                ),
                                actions: [
                                  TextButton(
                                    onPressed: () => Get.back(),
                                    child: const Text(
                                      'Selesai',
                                      style: TextStyle(
                                        fontWeight: FontWeight.w700,
                                        color: AppColor.primary,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            );
                          } catch (e) {
                            if (context.mounted) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(
                                    'Gagal mengirim pendaftaran: ${e.toString().replaceFirst('Exception: ', '')}',
                                  ),
                                  backgroundColor: AppColor.danger,
                                ),
                              );
                            }
                          } finally {
                            isSubmitting.value = false;
                          }
                        },
                  child: isSubmitting.value
                      ? const SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(
                            strokeWidth: 2.2,
                            color: Colors.white,
                          ),
                        )
                      : const Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.send_rounded, size: 18),
                            SizedBox(width: 8),
                            Text(
                              'Ajukan Pendaftaran Gratis',
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ],
                        ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
