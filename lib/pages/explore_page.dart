import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pnongki/controller/explore_controller.dart';
import 'package:pnongki/utilities/color.dart';
import 'package:pnongki/widgets/spot_card.dart';

class ExplorePage extends StatelessWidget {
  const ExplorePage({super.key});

  @override
  Widget build(BuildContext context) {
    final ExploreController ctrl = Get.put(ExploreController());
    final canPop = Navigator.canPop(context);

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 18, 24, 4),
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
                    'Explore Spot',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.w800,
                      letterSpacing: -0.5,
                      color: AppColor.textPrimary,
                    ),
                  ),
                ],
              ),
            ),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 24),
              child: Text(
                'Temukan tempat nongki terbaik di sekitarmu',
                style: TextStyle(fontSize: 13, color: AppColor.textSecondary),
              ),
            ),

            const SizedBox(height: 16),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: AppColor.border),
                  boxShadow: [
                    BoxShadow(
                      color: AppColor.shadow.withValues(alpha: 0.06),
                      blurRadius: 14,
                      offset: const Offset(0, 4),
                      spreadRadius: 0,
                    ),
                  ],
                ),
                child: TextField(
                  controller: ctrl.searchController,
                  style: const TextStyle(fontSize: 14, color: AppColor.textPrimary),
                  decoration: InputDecoration(
                    hintText: 'Cari nama cafe, daerah, atau suasana...',
                    hintStyle: const TextStyle(fontSize: 13, color: AppColor.textMuted),
                    prefixIcon: const Icon(Icons.search_rounded, color: AppColor.primary, size: 22),
                    suffixIcon: Obx(() {
                      if (ctrl.searchQuery.value.isNotEmpty) {
                        return IconButton(
                          icon: const Icon(Icons.close_rounded, size: 18, color: AppColor.textMuted),
                          onPressed: () => ctrl.clearSearch(),
                        );
                      }
                      return const SizedBox.shrink();
                    }),
                    border: InputBorder.none,
                    contentPadding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 16),

            SizedBox(
              height: 40,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 24),
                physics: const BouncingScrollPhysics(),
                itemCount: ctrl.categories.length,
                separatorBuilder: (_, __) => const SizedBox(width: 8),
                itemBuilder: (context, index) {
                  final cat = ctrl.categories[index];
                  return Obx(() {
                    final isSelected = ctrl.selectedCategory.value == cat;
                    return GestureDetector(
                      onTap: () => ctrl.selectCategory(cat),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                        decoration: BoxDecoration(
                          color: isSelected ? AppColor.primary : Colors.white,
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                            color: isSelected ? AppColor.primary : AppColor.border,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: AppColor.shadow.withValues(alpha: isSelected ? 0.08 : 0.04),
                              blurRadius: 8,
                              offset: const Offset(0, 3),
                              spreadRadius: 0,
                            ),
                          ],
                        ),
                        child: Text(
                          cat,
                          style: TextStyle(
                            fontSize: 12.5,
                            fontWeight: FontWeight.w700,
                            color: isSelected ? Colors.white : AppColor.textDark,
                          ),
                        ),
                      ),
                    );
                  });
                },
              ),
            ),

            const SizedBox(height: 14),

            Expanded(
              child: Obx(() {
                final filtered = ctrl.filteredSpots;

                if (ctrl.spotController.isLoading.value &&
                    ctrl.spotController.spots.isEmpty) {
                  return const Center(
                    child: CircularProgressIndicator(color: AppColor.primary),
                  );
                }

                if (filtered.isEmpty) {
                  return RefreshIndicator(
                    color: AppColor.primary,
                    backgroundColor: Colors.white,
                    onRefresh: () => ctrl.spotController.fetchSpots(),
                    child: LayoutBuilder(
                      builder: (context, constraints) => SingleChildScrollView(
                        physics: const AlwaysScrollableScrollPhysics(
                          parent: BouncingScrollPhysics(),
                        ),
                        child: ConstrainedBox(
                          constraints: BoxConstraints(minHeight: constraints.maxHeight),
                          child: Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Container(
                                  padding: const EdgeInsets.all(20),
                                  decoration: BoxDecoration(
                                    color: AppColor.surface,
                                    shape: BoxShape.circle,
                                    border: Border.all(color: AppColor.border),
                                  ),
                                  child: const Icon(
                                    Icons.search_off_rounded,
                                    size: 48,
                                    color: AppColor.textMuted,
                                  ),
                                ),
                                const SizedBox(height: 16),
                                const Text(
                                  'Spot tidak ditemukan',
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w700,
                                    color: AppColor.textHeading,
                                  ),
                                ),
                                const SizedBox(height: 6),
                                const Text(
                                  'Coba gunakan kata kunci atau filter kategori lain',
                                  style: TextStyle(fontSize: 13, color: AppColor.textSecondary),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  );
                }

                return RefreshIndicator(
                  color: AppColor.primary,
                  onRefresh: () => ctrl.spotController.fetchSpots(),
                  child: GridView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 4),
                    physics: const AlwaysScrollableScrollPhysics(
                      parent: BouncingScrollPhysics(),
                    ),
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 14,
                      mainAxisSpacing: 16,
                      childAspectRatio: 0.70,
                    ),
                    itemCount: filtered.length,
                    itemBuilder: (context, index) {
                      final spot = filtered[index];
                      final originalIndex = ctrl.spotController.spots.indexOf(spot);
                      return ExploreSpotGridCard(
                        spot: spot,
                        onFavorite: () {
                          if (originalIndex != -1) {
                            ctrl.spotController.toggleFavorite(originalIndex);
                          }
                        },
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
