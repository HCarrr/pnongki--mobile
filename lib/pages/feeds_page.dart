import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pnongki/controller/feed_controller.dart';
import 'package:pnongki/utilities/color.dart';
import 'package:pnongki/widgets/create_post_sheet.dart';
import 'package:pnongki/widgets/feed_card.dart';

class FeedsPage extends StatelessWidget {
  const FeedsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final FeedController ctrl = Get.put(FeedController());
    final canPop = Navigator.canPop(context);

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 18, 24, 12),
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
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Text(
                          'Komunitas Feeds',
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.w800,
                            letterSpacing: -0.5,
                            color: AppColor.textPrimary,
                          ),
                        ),
                        SizedBox(height: 2),
                        Text(
                          'Cerita, review & ajakan nongkrong seru',
                          style: TextStyle(fontSize: 13, color: AppColor.textSecondary),
                        ),
                      ],
                    ),
                  ),
                  Row(
                    children: [
                      GestureDetector(
                        onTap: () => CreatePostSheet.show(context, ctrl, initialType: 'ajakan'),
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 8),
                          decoration: BoxDecoration(
                            color: AppColor.secondaryLight,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: AppColor.secondary.withValues(alpha: 0.3)),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: const [
                              Icon(Icons.groups_rounded, size: 16, color: AppColor.secondary),
                              SizedBox(width: 5),
                              Text(
                                'Ajak',
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w800,
                                  color: AppColor.secondary,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      GestureDetector(
                        onTap: () => CreatePostSheet.show(context, ctrl, initialType: 'cerita'),
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                          decoration: BoxDecoration(
                            color: AppColor.primary,
                            borderRadius: BorderRadius.circular(12),
                            boxShadow: [
                              BoxShadow(
                                color: AppColor.shadow.withValues(alpha: 0.12),
                                blurRadius: 8,
                                offset: const Offset(0, 2),
                              ),
                            ],
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: const [
                              Icon(Icons.add_photo_alternate_rounded, size: 16, color: Colors.white),
                              SizedBox(width: 5),
                              Text(
                                'Post',
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w800,
                                  color: Colors.white,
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

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 4),
              child: SizedBox(
                height: 36,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: ctrl.filterOptions.length,
                  separatorBuilder: (_, _) => const SizedBox(width: 8),
                  itemBuilder: (context, index) {
                    final option = ctrl.filterOptions[index];
                    final isAjakan = option == 'Ajakan Nongki';

                    return Obx(() {
                      final isSelected = ctrl.activeFilter.value == option;
                      return GestureDetector(
                        onTap: () => ctrl.setFilter(option),
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
                          decoration: BoxDecoration(
                            color: isSelected
                                ? (isAjakan ? AppColor.secondary : AppColor.primary)
                                : AppColor.surface,
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(
                              color: isSelected
                                  ? (isAjakan ? AppColor.secondary : AppColor.primary)
                                  : AppColor.border,
                            ),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              if (isAjakan) ...[
                                Icon(
                                  Icons.groups_rounded,
                                  size: 14,
                                  color: isSelected ? Colors.white : AppColor.secondary,
                                ),
                                const SizedBox(width: 5),
                              ],
                              Text(
                                option,
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: isSelected ? FontWeight.w800 : FontWeight.w600,
                                  color: isSelected ? Colors.white : AppColor.textDark,
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    });
                  },
                ),
              ),
            ),

            const SizedBox(height: 8),
            const Divider(height: 1, color: AppColor.surfaceLight),

            Expanded(
              child: Obx(() {
                final list = ctrl.filteredFeeds;

                if (ctrl.isLoading.value && ctrl.feeds.isEmpty) {
                  return const Center(
                    child: CircularProgressIndicator(color: AppColor.primary),
                  );
                }

                if (list.isEmpty) {
                  final isAjakanFilter = ctrl.activeFilter.value == 'Ajakan Nongki';
                  return RefreshIndicator(
                    color: AppColor.primary,
                    backgroundColor: Colors.white,
                    onRefresh: () => ctrl.fetchFeeds(),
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
                                  padding: const EdgeInsets.all(22),
                                  decoration: BoxDecoration(
                                    color: AppColor.surface,
                                    shape: BoxShape.circle,
                                    border: Border.all(color: AppColor.border),
                                  ),
                                  child: Icon(
                                    isAjakanFilter ? Icons.groups_outlined : Icons.forum_outlined,
                                    size: 48,
                                    color: AppColor.textMuted,
                                  ),
                                ),
                                const SizedBox(height: 16),
                                Text(
                                  isAjakanFilter
                                      ? 'Belum ada ajakan nongkrong'
                                      : 'Belum ada cerita feeds',
                                  style: const TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w700,
                                    color: AppColor.textHeading,
                                  ),
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  isAjakanFilter
                                      ? 'Yuk ajak teman-teman nongkrong bareng di cafe favoritmu!'
                                      : 'Jadilah yang pertama membagikan foto tempat nongki favoritmu!',
                                  textAlign: TextAlign.center,
                                  style: const TextStyle(fontSize: 13, color: AppColor.textSecondary),
                                ),
                                const SizedBox(height: 18),
                                ElevatedButton.icon(
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: isAjakanFilter ? AppColor.secondary : AppColor.primary,
                                    foregroundColor: Colors.white,
                                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                                    elevation: 0,
                                  ),
                                  onPressed: () => CreatePostSheet.show(
                                    context,
                                    ctrl,
                                    initialType: isAjakanFilter ? 'ajakan' : 'cerita',
                                  ),
                                  icon: Icon(
                                    isAjakanFilter ? Icons.groups_rounded : Icons.add_a_photo_rounded,
                                    size: 18,
                                  ),
                                  label: Text(
                                    isAjakanFilter ? 'Buat Ajakan Sekarang' : 'Buat Post Pertama',
                                  ),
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
                  onRefresh: () => ctrl.fetchFeeds(),
                  child: ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                    physics: const AlwaysScrollableScrollPhysics(
                      parent: BouncingScrollPhysics(),
                    ),
                    itemCount: list.length,
                    itemBuilder: (context, index) {
                      final feed = list[index];
                      return FeedCard(feed: feed, controller: ctrl);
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
