import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pnongki/controller/feed_controller.dart';
import 'package:pnongki/utilities/color.dart';

class CommentsSheet extends StatelessWidget {
  final Map<String, dynamic> feed;
  final FeedController controller;

  const CommentsSheet({
    super.key,
    required this.feed,
    required this.controller,
  });

  static void show(BuildContext context, Map<String, dynamic> feed, FeedController controller) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => CommentsSheet(feed: feed, controller: controller),
    );
  }

  @override
  Widget build(BuildContext context) {
    final TextEditingController textCtrl = TextEditingController();
    final feedId = feed['id'] as int;

    void submitComment() {
      if (textCtrl.text.trim().isNotEmpty) {
        controller.addComment(feedId, textCtrl.text);
        textCtrl.clear();
      }
    }

    return Container(
      height: MediaQuery.of(context).size.height * 0.72,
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
                Obx(() {
                  final curFeed = controller.feeds.firstWhere(
                    (f) => f['id'] == feedId,
                    orElse: () => feed,
                  );
                  final comments = curFeed['comments'] as List? ?? [];
                  return Text(
                    'Komentar (${comments.length})',
                    style: const TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w800,
                      color: AppColor.textPrimary,
                    ),
                  );
                }),
                GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: Container(
                    padding: const EdgeInsets.all(6),
                    decoration: BoxDecoration(
                      color: AppColor.surfaceLight,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.close_rounded, size: 18, color: AppColor.textSecondary),
                  ),
                ),
              ],
            ),
          ),
          const Divider(height: 20, color: AppColor.surfaceLight),

          Expanded(
            child: Obx(() {
              final curFeed = controller.feeds.firstWhere(
                (f) => f['id'] == feedId,
                orElse: () => feed,
              );
              final comments = (curFeed['comments'] as List? ?? []).reversed.toList();

              if (comments.isEmpty) {
                return Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: AppColor.surfaceGreen,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(Icons.chat_bubble_outline_rounded, size: 36, color: AppColor.primary),
                      ),
                      const SizedBox(height: 12),
                      const Text(
                        'Belum ada komentar',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                          color: AppColor.textHeading,
                        ),
                      ),
                      const SizedBox(height: 4),
                      const Text(
                        'Jadilah orang pertama yang memberi komentar!',
                        style: TextStyle(fontSize: 12, color: AppColor.textSecondary),
                      ),
                    ],
                  ),
                );
              }

              return ListView.separated(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                physics: const BouncingScrollPhysics(),
                itemCount: comments.length,
                separatorBuilder: (_, __) => const SizedBox(height: 16),
                itemBuilder: (context, index) {
                  final c = comments[index] as Map<String, dynamic>;
                  return Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: 38,
                        height: 38,
                        decoration: BoxDecoration(
                          color: AppColor.surfaceLight,
                          shape: BoxShape.circle,
                          border: Border.all(color: AppColor.border),
                        ),
                        alignment: Alignment.center,
                        child: Text(
                          c['userInitial'] as String? ?? 'U',
                          style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w800,
                            color: AppColor.primary,
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: AppColor.surface,
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(color: AppColor.surfaceLight),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    c['userName'] as String? ?? 'Pengunjung',
                                    style: const TextStyle(
                                      fontSize: 13,
                                      fontWeight: FontWeight.w700,
                                      color: AppColor.textPrimary,
                                    ),
                                  ),
                                  Text(
                                    c['timeAgo'] as String? ?? 'Baru saja',
                                    style: const TextStyle(
                                      fontSize: 11,
                                      color: AppColor.textMuted,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 6),
                              Text(
                                c['text'] as String? ?? '',
                                style: const TextStyle(
                                  fontSize: 12.5,
                                  color: AppColor.textBody,
                                  height: 1.4,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  );
                },
              );
            }),
          ),

          Container(
            padding: const EdgeInsets.fromLTRB(16, 10, 16, 18),
            decoration: const BoxDecoration(
              color: Colors.white,
              border: Border(top: BorderSide(color: AppColor.surfaceLight)),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Container(
                    decoration: BoxDecoration(
                      color: AppColor.surface,
                      borderRadius: BorderRadius.circular(24),
                      border: Border.all(color: AppColor.border),
                    ),
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: TextField(
                      controller: textCtrl,
                      decoration: const InputDecoration(
                        hintText: 'Tulis tanggapan atau pertanyaan...',
                        hintStyle: TextStyle(fontSize: 13, color: AppColor.textMuted),
                        border: InputBorder.none,
                      ),
                      onSubmitted: (_) => submitComment(),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                GestureDetector(
                  onTap: submitComment,
                  child: Container(
                    padding: const EdgeInsets.all(12),
                    decoration: const BoxDecoration(
                      color: AppColor.primary,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.send_rounded, size: 18, color: Colors.white),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
