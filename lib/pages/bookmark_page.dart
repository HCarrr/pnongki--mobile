import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pnongki/controller/spot_controller.dart';
import 'package:pnongki/routes/route_name.dart';
import 'package:pnongki/utilities/color.dart';

class BookmarkPage extends StatelessWidget {
  const BookmarkPage({super.key});

  @override
  Widget build(BuildContext context) {
    final SpotController controller = Get.find<SpotController>();
    final canPop = Navigator.canPop(context);

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: EdgeInsets.fromLTRB(canPop ? 16 : 24, 18, 24, 4),
              child: Row(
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
                    'Bookmark',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.w800,
                      color: AppColor.textPrimary,
                    ),
                  ),
                ],
              ),
            ),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 24),
              child: Text(
                'Spot nongkrong yang telah kamu simpan',
                style: TextStyle(
                  fontSize: 13,
                  color: AppColor.textSecondary,
                ),
              ),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: Obx(() {
                final bookmarked = controller.spots
                    .where((s) => s['isFavorite'] == true)
                    .toList();

                if (bookmarked.isEmpty) {
                  return RefreshIndicator(
                    color: AppColor.primary,
                    backgroundColor: Colors.white,
                    onRefresh: () => controller.fetchSpots(),
                    child: LayoutBuilder(
                      builder: (context, constraints) => SingleChildScrollView(
                        physics: const AlwaysScrollableScrollPhysics(
                          parent: BouncingScrollPhysics(),
                        ),
                        child: ConstrainedBox(
                          constraints: BoxConstraints(minHeight: constraints.maxHeight),
                          child: Center(
                            child: Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 32),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Container(
                                    padding: const EdgeInsets.all(22),
                                    decoration: BoxDecoration(
                                      color: AppColor.surface,
                                      shape: BoxShape.circle,
                                      border: Border.all(color: AppColor.border),
                                      boxShadow: [
                                        BoxShadow(
                                          color: AppColor.shadow.withValues(alpha: 0.04),
                                          blurRadius: 16,
                                          offset: const Offset(0, 4),
                                        ),
                                      ],
                                    ),
                                    child: const Icon(
                                      Icons.bookmark_border_rounded,
                                      size: 48,
                                      color: AppColor.textMuted,
                                    ),
                                  ),
                                  const SizedBox(height: 18),
                                  const Text(
                                    'Belum ada spot tersimpan',
                                    style: TextStyle(
                                      fontSize: 17,
                                      fontWeight: FontWeight.w700,
                                      color: AppColor.textHeading,
                                    ),
                                  ),
                                  const SizedBox(height: 6),
                                  const Text(
                                    'Temukan spot favoritmu di Home atau Explore lalu tekan ikon hati untuk menyimpannya.',
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      fontSize: 13,
                                      color: AppColor.textSecondary,
                                      height: 1.4,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  );
                }

                return RefreshIndicator(
                  color: AppColor.primary,
                  backgroundColor: Colors.white,
                  onRefresh: () => controller.fetchSpots(),
                  child: ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    physics: const AlwaysScrollableScrollPhysics(
                      parent: BouncingScrollPhysics(),
                    ),
                    itemCount: bookmarked.length,
                  itemBuilder: (context, index) {
                    final spot = bookmarked[index];
                    final originalIndex = controller.spots.indexOf(spot);

                    return GestureDetector(
                      onTap: () {
                        Get.toNamed(RouteName.detailPage, arguments: spot);
                      },
                      child: Container(
                        margin: const EdgeInsets.only(bottom: 16),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(color: AppColor.border),
                          boxShadow: [
                            BoxShadow(
                              color: AppColor.shadow.withValues(alpha: 0.08),
                              blurRadius: 18,
                              offset: const Offset(0, 5),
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
                        child: Row(
                          children: [
                            ClipRRect(
                              borderRadius: const BorderRadius.horizontal(
                                left: Radius.circular(19),
                              ),
                              child: Image.network(
                                spot['image'] as String,
                                width: 110,
                                height: 110,
                                fit: BoxFit.cover,
                                errorBuilder: (_, _, _) => Container(
                                  width: 110,
                                  height: 110,
                                  color: AppColor.surfaceLight,
                                  child: const Icon(Icons.image_not_supported, color: AppColor.borderLight),
                                ),
                              ),
                            ),
                            Expanded(
                              child: Padding(
                                padding: const EdgeInsets.all(14),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(
                                          spot['category'] as String,
                                          style: const TextStyle(
                                            color: AppColor.primary,
                                            fontSize: 11,
                                            fontWeight: FontWeight.w700,
                                          ),
                                        ),
                                        GestureDetector(
                                          onTap: () => controller.toggleFavorite(originalIndex),
                                          child: const Icon(
                                            Icons.favorite_rounded,
                                            size: 20,
                                            color: Colors.red,
                                          ),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      spot['name'] as String,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: const TextStyle(
                                        fontSize: 15,
                                        fontWeight: FontWeight.w800,
                                        color: AppColor.textPrimary,
                                      ),
                                    ),
                                    const SizedBox(height: 6),
                                    Row(
                                      children: [
                                        const Icon(Icons.location_on_outlined, size: 14, color: AppColor.textSecondary),
                                        const SizedBox(width: 3),
                                        Text(
                                          spot['location'] as String,
                                          style: const TextStyle(
                                            fontSize: 12,
                                            color: AppColor.textSecondary,
                                            fontWeight: FontWeight.w500,
                                          ),
                                        ),
                                        const Spacer(),
                                        const Icon(Icons.star_rounded, size: 16, color: AppColor.warning),
                                        const SizedBox(width: 2),
                                        Text(
                                          '${spot['rating']}',
                                          style: const TextStyle(
                                            fontSize: 12,
                                            fontWeight: FontWeight.w800,
                                            color: AppColor.textPrimary,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
                );
              }),
            ),
          ],
        ),
      ),
    );
  }
}
