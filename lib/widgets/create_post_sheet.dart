import 'dart:convert';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:pnongki/controller/feed_controller.dart';
import 'package:pnongki/controller/spot_controller.dart';
import 'package:pnongki/utilities/color.dart';

class CreatePostSheet extends StatelessWidget {
  final FeedController controller;
  final String initialType;

  const CreatePostSheet({
    super.key,
    required this.controller,
    this.initialType = 'cerita',
  });

  static void show(
    BuildContext context,
    FeedController controller, {
    String initialType = 'cerita',
  }) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => CreatePostSheet(
        controller: controller,
        initialType: initialType,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final RxString postType = initialType.obs;

    final captionCtrl = TextEditingController();
    final ajakanCaptionCtrl = TextEditingController();
    final customTimeCtrl = TextEditingController();
    final customActivityCtrl = TextEditingController();

    final RxList<String> spotNames = <String>[].obs;
    if (Get.isRegistered<SpotController>()) {
      final loadedNames = Get.find<SpotController>()
          .spots
          .map((s) => s['name']?.toString() ?? '')
          .where((n) => n.isNotEmpty)
          .toList();
      spotNames.assignAll(loadedNames);
    }
    final List<String> availableSpots = spotNames.isNotEmpty
        ? spotNames.toList()
        : const [
            'Kopi Tuku',
            'Sejiwa Coffee',
            'Tempat Nongki Rooftop',
            'Armor Kopi Dago',
            'Kopi Toko Djawa',
          ];

    final RxString spotName = availableSpots.first.obs;
    final RxDouble rating = 5.0.obs;
    final RxBool isSubmitting = false.obs;
    final Rx<Uint8List?> pickedImageBytes = Rx<Uint8List?>(null);
    final RxString selectedPresetImage = ''.obs;
    final ImagePicker picker = ImagePicker();

    final RxString selectedMeetupTime = 'Hari Ini, 16:30 WIB'.obs;
    final RxString selectedActivity = 'Nugas Bareng Skripsi 💻'.obs;
    final RxInt maxParticipants = 5.obs;

    final List<String> meetupTimePresets = const [
      'Hari Ini, 16:30 WIB',
      'Hari Ini, 19:30 WIB',
      'Besok, 15:00 WIB',
      'Besok Malam, 19:30 WIB',
      'Sabtu Sore, 16:00 WIB',
    ];

    final List<String> activityPresets = const [
      'Nugas Bareng Skripsi 💻',
      'Ngopi & Ngobrol Santai ☕',
      'Mabar Game / Boardgame 🎮',
      'Diskusi Tech & Startup 💡',
      'Hunting Foto Aesthetic 📸',
    ];

    final List<String> presetImages = const [
      'https://images.unsplash.com/photo-1501339847302-ac426a4a7cbb?w=800',
      'https://images.unsplash.com/photo-1554118811-1e0d58224f24?w=800',
      'https://images.unsplash.com/photo-1445116572660-236099ec97a0?w=800',
      'https://images.unsplash.com/photo-1517248135467-4c7edcad34c4?w=800',
    ];

    Future<void> pickFromSource(ImageSource source) async {
      try {
        final XFile? photo = await picker.pickImage(
          source: source,
          imageQuality: 60,
          maxWidth: 640,
        );
        if (photo != null) {
          final bytes = await photo.readAsBytes();
          pickedImageBytes.value = bytes;
          selectedPresetImage.value = '';
        }
      } catch (e) {
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Gagal mengakses kamera/galeri: $e'),
              backgroundColor: AppColor.danger,
            ),
          );
        }
      }
    }

    return Container(
      height: MediaQuery.of(context).size.height * 0.90,
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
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
      child: Column(
        children: [
          const SizedBox(height: 12),
          Container(
            width: 44,
            height: 4.5,
            decoration: BoxDecoration(
              color: AppColor.borderLight,
              borderRadius: BorderRadius.circular(10),
            ),
          ),
          const SizedBox(height: 14),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Obx(
                  () => Text(
                    postType.value == 'ajakan'
                        ? 'Buat Ajakan Nongkrong'
                        : 'Bagikan Cerita Nongki',
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w800,
                      color: AppColor.textPrimary,
                    ),
                  ),
                ),
                GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: Container(
                    padding: const EdgeInsets.all(6),
                    decoration: const BoxDecoration(
                      color: AppColor.surfaceLight,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.close_rounded, size: 18, color: AppColor.textSecondary),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Container(
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                color: AppColor.surfaceLight,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: AppColor.border),
              ),
              child: Obx(
                () => Row(
                  children: [
                    Expanded(
                      child: GestureDetector(
                        onTap: () => postType.value = 'cerita',
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          padding: const EdgeInsets.symmetric(vertical: 8),
                          decoration: BoxDecoration(
                            color: postType.value == 'cerita'
                                ? Colors.white
                                : Colors.transparent,
                            borderRadius: BorderRadius.circular(10),
                            boxShadow: postType.value == 'cerita'
                                ? [
                                    BoxShadow(
                                      color: AppColor.shadow.withValues(alpha: 0.06),
                                      blurRadius: 6,
                                      offset: const Offset(0, 2),
                                    ),
                                  ]
                                : null,
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.rate_review_rounded,
                                size: 16,
                                color: postType.value == 'cerita'
                                    ? AppColor.primary
                                    : AppColor.textSecondary,
                              ),
                              const SizedBox(width: 6),
                              Text(
                                'Cerita & Review',
                                style: TextStyle(
                                  fontSize: 12.5,
                                  fontWeight: FontWeight.w800,
                                  color: postType.value == 'cerita'
                                      ? AppColor.primary
                                      : AppColor.textSecondary,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    Expanded(
                      child: GestureDetector(
                        onTap: () => postType.value = 'ajakan',
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          padding: const EdgeInsets.symmetric(vertical: 8),
                          decoration: BoxDecoration(
                            color: postType.value == 'ajakan'
                                ? AppColor.secondary
                                : Colors.transparent,
                            borderRadius: BorderRadius.circular(10),
                            boxShadow: postType.value == 'ajakan'
                                ? [
                                    BoxShadow(
                                      color: AppColor.secondary.withValues(alpha: 0.2),
                                      blurRadius: 6,
                                      offset: const Offset(0, 2),
                                    ),
                                  ]
                                : null,
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.groups_rounded,
                                size: 17,
                                color: postType.value == 'ajakan'
                                    ? Colors.white
                                    : AppColor.textSecondary,
                              ),
                              const SizedBox(width: 6),
                              Text(
                                'Ajak Nongkrong',
                                style: TextStyle(
                                  fontSize: 12.5,
                                  fontWeight: FontWeight.w800,
                                  color: postType.value == 'ajakan'
                                      ? Colors.white
                                      : AppColor.textSecondary,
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
            ),
          ),

          const SizedBox(height: 8),
          const Divider(height: 14, color: AppColor.surfaceLight),

          Expanded(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Obx(() {
                if (postType.value == 'ajakan') {
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: AppColor.secondaryLight,
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(color: AppColor.secondary.withValues(alpha: 0.3)),
                        ),
                        child: Row(
                          children: const [
                            Icon(Icons.tips_and_updates_outlined, size: 20, color: AppColor.secondary),
                            SizedBox(width: 10),
                            Expanded(
                              child: Text(
                                'Ajak teman atau komunitas nongkrong bareng di cafe favoritmu. Pengguna lain bisa langsung join!',
                                style: TextStyle(
                                  fontSize: 11.5,
                                  color: AppColor.secondary,
                                  fontWeight: FontWeight.w600,
                                  height: 1.35,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 16),

                      const Text(
                        'Pilih Tempat Nongkrong',
                        style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: AppColor.textBody),
                      ),
                      const SizedBox(height: 8),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: availableSpots.map((spot) {
                          final isSelected = spotName.value == spot;
                          return ChoiceChip(
                            label: Text(spot),
                            selected: isSelected,
                            onSelected: (selected) {
                              if (selected) spotName.value = spot;
                            },
                            labelStyle: TextStyle(
                              fontSize: 12,
                              fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                              color: isSelected ? Colors.white : AppColor.textDark,
                            ),
                            selectedColor: AppColor.secondary,
                            backgroundColor: AppColor.surfaceLight,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                              side: BorderSide(
                                color: isSelected ? AppColor.secondary : AppColor.border,
                              ),
                            ),
                          );
                        }).toList(),
                      ),

                      const SizedBox(height: 16),

                      const Text(
                        'Waktu & Jadwal Nongkrong',
                        style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: AppColor.textBody),
                      ),
                      const SizedBox(height: 8),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: meetupTimePresets.map((timePreset) {
                          final isSelected = selectedMeetupTime.value == timePreset;
                          return ChoiceChip(
                            label: Text(timePreset),
                            selected: isSelected,
                            onSelected: (selected) {
                              if (selected) {
                                selectedMeetupTime.value = timePreset;
                                customTimeCtrl.clear();
                              }
                            },
                            labelStyle: TextStyle(
                              fontSize: 11.5,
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

                      const SizedBox(height: 16),

                      const Text(
                        'Aktivitas / Rencana Bareng',
                        style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: AppColor.textBody),
                      ),
                      const SizedBox(height: 8),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: activityPresets.map((act) {
                          final isSelected = selectedActivity.value == act;
                          return ChoiceChip(
                            label: Text(act),
                            selected: isSelected,
                            onSelected: (selected) {
                              if (selected) {
                                selectedActivity.value = act;
                                customActivityCtrl.clear();
                              }
                            },
                            labelStyle: TextStyle(
                              fontSize: 11.5,
                              fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                              color: isSelected ? Colors.white : AppColor.textDark,
                            ),
                            selectedColor: AppColor.secondary,
                            backgroundColor: AppColor.surfaceLight,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                              side: BorderSide(
                                color: isSelected ? AppColor.secondary : AppColor.border,
                              ),
                            ),
                          );
                        }).toList(),
                      ),

                      const SizedBox(height: 16),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            'Maksimal Peserta (Kuota)',
                            style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: AppColor.textBody),
                          ),
                          Row(
                            children: [3, 4, 5, 6, 8].map((count) {
                              final isSelected = maxParticipants.value == count;
                              return GestureDetector(
                                onTap: () => maxParticipants.value = count,
                                child: Container(
                                  margin: const EdgeInsets.only(left: 6),
                                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                                  decoration: BoxDecoration(
                                    color: isSelected ? AppColor.primary : AppColor.surfaceLight,
                                    borderRadius: BorderRadius.circular(8),
                                    border: Border.all(
                                      color: isSelected ? AppColor.primary : AppColor.border,
                                    ),
                                  ),
                                  child: Text(
                                    '$count',
                                    style: TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w800,
                                      color: isSelected ? Colors.white : AppColor.textDark,
                                    ),
                                  ),
                                ),
                              );
                            }).toList(),
                          ),
                        ],
                      ),

                      const SizedBox(height: 16),

                      const Text(
                        'Foto Banner Spot',
                        style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: AppColor.textBody),
                      ),
                      const SizedBox(height: 8),

                      _buildPhotoSelector(
                        pickedImageBytes: pickedImageBytes,
                        selectedPresetImage: selectedPresetImage,
                        presetImages: presetImages,
                        onPickCamera: () => pickFromSource(ImageSource.camera),
                        onPickGallery: () => pickFromSource(ImageSource.gallery),
                      ),

                      const SizedBox(height: 16),

                      const Text(
                        'Pesan / Catatan Tambahan',
                        style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: AppColor.textBody),
                      ),
                      const SizedBox(height: 6),
                      Container(
                        decoration: BoxDecoration(
                          color: AppColor.surface,
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(color: AppColor.border),
                        ),
                        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
                        child: TextField(
                          controller: ajakanCaptionCtrl,
                          maxLines: 3,
                          decoration: const InputDecoration(
                            hintText: 'Misal: Meja lantai 2 udah dipesan, santai aja siapa cepat dia dapat!',
                            hintStyle: TextStyle(fontSize: 13, color: AppColor.textMuted, height: 1.4),
                            border: InputBorder.none,
                          ),
                        ),
                      ),

                      const SizedBox(height: 24),

                      SizedBox(
                        width: double.infinity,
                        height: 50,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColor.secondary,
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                            ),
                            elevation: 0,
                          ),
                          onPressed: isSubmitting.value
                              ? null
                              : () async {
                                  final caption = ajakanCaptionCtrl.text.trim().isEmpty
                                      ? 'Yuk kumpul nongkrong dan ${selectedActivity.value.toLowerCase()} di ${spotName.value}! Jangan ragu gabung yaa.'
                                      : ajakanCaptionCtrl.text.trim();

                                  final String finalImage = pickedImageBytes.value != null
                                      ? 'data:image/jpeg;base64,${base64Encode(pickedImageBytes.value!)}'
                                      : (selectedPresetImage.value.isNotEmpty
                                          ? selectedPresetImage.value
                                          : presetImages[1]);

                                  isSubmitting.value = true;
                                  final ok = await controller.createAjakan(
                                    spotName: spotName.value,
                                    spotLocation: 'Bandung',
                                    spotCategory: 'Cafe & Workspace',
                                    meetupDate: selectedMeetupTime.value,
                                    activity: selectedActivity.value,
                                    maxParticipants: maxParticipants.value,
                                    caption: caption,
                                    image: finalImage,
                                    tags: [
                                      '#AjakNongki',
                                      '#${spotName.value.replaceAll(' ', '')}',
                                      '#pNongki',
                                    ],
                                  );
                                  isSubmitting.value = false;

                                  if (ok && context.mounted) {
                                    Navigator.pop(context);

                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        content: Row(
                                          children: const [
                                            Icon(Icons.check_circle_rounded,
                                                color: Colors.white, size: 20),
                                            SizedBox(width: 8),
                                            Text(
                                                'Ajakan nongkrong berhasil di-upload ke Feeds! 🎉'),
                                          ],
                                        ),
                                        backgroundColor: AppColor.secondary,
                                        behavior: SnackBarBehavior.floating,
                                        shape: RoundedRectangleBorder(
                                            borderRadius: BorderRadius.circular(12)),
                                      ),
                                    );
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
                                    Icon(Icons.groups_rounded, size: 20),
                                    SizedBox(width: 8),
                                    Text(
                                      'Publikasikan Ajakan Nongkrong',
                                      style: TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                  ],
                                ),
                        ),
                      ),
                      const SizedBox(height: 20),
                    ],
                  );
                }

                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Pilih Tempat Nongki',
                      style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: AppColor.textBody),
                    ),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: availableSpots.map((spot) {
                        final isSelected = spotName.value == spot;
                        return ChoiceChip(
                          label: Text(spot),
                          selected: isSelected,
                          onSelected: (selected) {
                            if (selected) spotName.value = spot;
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

                    const SizedBox(height: 18),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Rating Pengalamanmu',
                          style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: AppColor.textBody),
                        ),
                        Row(
                          children: List.generate(5, (starIdx) {
                            final filled = starIdx < rating.value.round();
                            return GestureDetector(
                              onTap: () {
                                rating.value = (starIdx + 1).toDouble();
                              },
                              child: Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 2),
                                child: Icon(
                                  Icons.star_rounded,
                                  size: 26,
                                  color: filled ? AppColor.star : AppColor.borderLight,
                                ),
                              ),
                            );
                          }),
                        ),
                      ],
                    ),

                    const SizedBox(height: 18),

                    const Text(
                      'Foto Suasana / Minuman',
                      style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: AppColor.textBody),
                    ),
                    const SizedBox(height: 8),

                    _buildPhotoSelector(
                      pickedImageBytes: pickedImageBytes,
                      selectedPresetImage: selectedPresetImage,
                      presetImages: presetImages,
                      onPickCamera: () => pickFromSource(ImageSource.camera),
                      onPickGallery: () => pickFromSource(ImageSource.gallery),
                    ),

                    const SizedBox(height: 18),

                    const Text(
                      'Cerita Pengalamanmu',
                      style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: AppColor.textBody),
                    ),
                    const SizedBox(height: 6),
                    Container(
                      decoration: BoxDecoration(
                        color: AppColor.surface,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(color: AppColor.border),
                      ),
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
                      child: TextField(
                        controller: captionCtrl,
                        maxLines: 4,
                        decoration: const InputDecoration(
                          hintText: 'Gimana rasa kopinya? Wifinya kenceng? Suasananya cozy buat nugas atau ngobrol?',
                          hintStyle: TextStyle(fontSize: 13, color: AppColor.textMuted, height: 1.4),
                          border: InputBorder.none,
                        ),
                      ),
                    ),

                    const SizedBox(height: 24),

                    SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColor.primary,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                          elevation: 0,
                        ),
                        onPressed: isSubmitting.value
                            ? null
                            : () async {
                                if (captionCtrl.text.trim().isEmpty) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                      content: Text(
                                          'Tuliskan cerita singkat tentang tempat nongki ini!'),
                                      backgroundColor: AppColor.danger,
                                    ),
                                  );
                                  return;
                                }

                                final String finalImage = pickedImageBytes.value != null
                                    ? 'data:image/jpeg;base64,${base64Encode(pickedImageBytes.value!)}'
                                    : (selectedPresetImage.value.isNotEmpty
                                        ? selectedPresetImage.value
                                        : presetImages[0]);

                                isSubmitting.value = true;
                                final ok = await controller.createPost(
                                  spotName: spotName.value,
                                  spotCategory: 'Coffee Shop',
                                  caption: captionCtrl.text,
                                  rating: rating.value,
                                  image: finalImage,
                                );
                                isSubmitting.value = false;

                                if (ok && context.mounted) {
                                  Navigator.pop(context);

                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Row(
                                        children: const [
                                          Icon(Icons.check_circle_rounded,
                                              color: Colors.white, size: 20),
                                          SizedBox(width: 8),
                                          Text('Cerita nongkimu berhasil dipublikasikan!'),
                                        ],
                                      ),
                                      backgroundColor: AppColor.primary,
                                      behavior: SnackBarBehavior.floating,
                                      shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(12)),
                                    ),
                                  );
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
                                    'Publikasikan ke Feeds',
                                    style: TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ],
                              ),
                      ),
                    ),
                    const SizedBox(height: 20),
                  ],
                );
              }),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPhotoSelector({
    required Rx<Uint8List?> pickedImageBytes,
    required RxString selectedPresetImage,
    required List<String> presetImages,
    required VoidCallback onPickCamera,
    required VoidCallback onPickGallery,
  }) {
    final hasLocalImage = pickedImageBytes.value != null;
    final hasPresetImage = selectedPresetImage.value.isNotEmpty;

    if (hasLocalImage) {
      return Stack(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: Image.memory(
              pickedImageBytes.value!,
              width: double.infinity,
              height: 180,
              fit: BoxFit.cover,
            ),
          ),
          Positioned(
            top: 8,
            right: 8,
            child: GestureDetector(
              onTap: () => pickedImageBytes.value = null,
              child: Container(
                padding: const EdgeInsets.all(6),
                decoration: const BoxDecoration(
                  color: Colors.black54,
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.close_rounded, size: 16, color: Colors.white),
              ),
            ),
          ),
        ],
      );
    } else if (hasPresetImage) {
      return Stack(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: Image.network(
              selectedPresetImage.value,
              width: double.infinity,
              height: 180,
              fit: BoxFit.cover,
            ),
          ),
          Positioned(
            top: 8,
            right: 8,
            child: GestureDetector(
              onTap: () => selectedPresetImage.value = '',
              child: Container(
                padding: const EdgeInsets.all(6),
                decoration: const BoxDecoration(
                  color: Colors.black54,
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.close_rounded, size: 16, color: Colors.white),
              ),
            ),
          ),
        ],
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: GestureDetector(
                onTap: onPickCamera,
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  decoration: BoxDecoration(
                    color: AppColor.surface,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: AppColor.border),
                  ),
                  child: Column(
                    children: const [
                      Icon(Icons.camera_alt_rounded, size: 24, color: AppColor.primary),
                      SizedBox(height: 4),
                      Text(
                        'Ambil Kamera',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          color: AppColor.primary,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: GestureDetector(
                onTap: onPickGallery,
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  decoration: BoxDecoration(
                    color: AppColor.infoLight,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: AppColor.infoBorder, width: 1.5),
                  ),
                  child: Column(
                    children: const [
                      Icon(Icons.photo_library_rounded, size: 24, color: AppColor.info),
                      SizedBox(height: 4),
                      Text(
                        'Pilih dari Galeri',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          color: AppColor.info,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        const Text(
          'Atau pilih contoh foto aesthetic:',
          style: TextStyle(fontSize: 11, color: AppColor.textSecondary),
        ),
        const SizedBox(height: 8),
        SizedBox(
          height: 70,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: presetImages.length,
            separatorBuilder: (_, _) => const SizedBox(width: 8),
            itemBuilder: (context, idx) {
              return GestureDetector(
                onTap: () {
                  selectedPresetImage.value = presetImages[idx];
                  pickedImageBytes.value = null;
                },
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: Image.network(
                    presetImages[idx],
                    width: 70,
                    height: 70,
                    fit: BoxFit.cover,
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
