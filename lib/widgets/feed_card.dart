import 'dart:convert';
import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pnongki/controller/feed_controller.dart';
import 'package:pnongki/utilities/color.dart';
import 'package:pnongki/widgets/comments_sheet.dart';

class FeedCard extends StatelessWidget {
  final Map<String, dynamic> feed;
  final FeedController controller;

  const FeedCard({
    super.key,
    required this.feed,
    required this.controller,
  });

  Widget _buildFeedImage(String imagePath) {
    if (imagePath.startsWith('data:image')) {
      try {
        final commaIdx = imagePath.indexOf(',');
        if (commaIdx != -1) {
          final bytes = base64Decode(imagePath.substring(commaIdx + 1));
          return Image.memory(
            bytes,
            width: double.infinity,
            height: 220,
            fit: BoxFit.cover,
            errorBuilder: (_, _, _) => _buildImagePlaceholder(),
          );
        }
      } catch (_) {
        return _buildImagePlaceholder();
      }
    }

    final isNetwork = imagePath.startsWith('http://') ||
        imagePath.startsWith('https://') ||
        imagePath.startsWith('blob:');

    if (isNetwork) {
      return Image.network(
        imagePath,
        width: double.infinity,
        height: 220,
        fit: BoxFit.cover,
        errorBuilder: (_, _, _) => _buildImagePlaceholder(),
      );
    }

    if (!kIsWeb && imagePath.isNotEmpty) {
      return Image.file(
        File(imagePath),
        width: double.infinity,
        height: 220,
        fit: BoxFit.cover,
        errorBuilder: (_, _, _) => _buildImagePlaceholder(),
      );
    }

    return _buildImagePlaceholder();
  }

  void _confirmDelete(BuildContext context, int feedId) {
    Get.dialog(
      AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Row(
          children: [
            Icon(Icons.delete_outline_rounded, color: AppColor.danger, size: 24),
            SizedBox(width: 10),
            Text(
              'Hapus Postingan?',
              style: TextStyle(fontWeight: FontWeight.w800, fontSize: 17),
            ),
          ],
        ),
        content: const Text(
          'Postingan ini akan dihapus dari linimasa feeds. Yakin ingin melanjutkan?',
          style: TextStyle(fontSize: 13, color: AppColor.textDark, height: 1.4),
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: const Text(
              'Batal',
              style: TextStyle(color: AppColor.textSecondary, fontWeight: FontWeight.w700),
            ),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColor.danger,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
              elevation: 0,
            ),
            onPressed: () {
              Get.back();
              controller.deleteFeed(feedId);
            },
            child: const Text(
              'Hapus',
              style: TextStyle(fontWeight: FontWeight.w700),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildImagePlaceholder() {
    return Container(
      height: 180,
      decoration: BoxDecoration(
        color: AppColor.surface,
        borderRadius: BorderRadius.circular(16),
      ),
      child: const Center(
        child: Icon(Icons.image_not_supported, color: AppColor.borderLight),
      ),
    );
  }

  Widget _buildAjakanBox(BuildContext context) {
    final int feedId = feed['id'] as int;
    final String meetupDate = feed['meetupDate'] as String? ?? 'Segera';
    final String activity = feed['activity'] as String? ?? 'Nongki Santai';
    final int maxParticipants = feed['maxParticipants'] as int? ?? 5;
    final List<String> participants =
        List<String>.from(feed['participants'] as List? ?? []);
    final bool isJoined = feed['isJoined'] as bool? ?? false;
    final bool isFull = participants.length >= maxParticipants && !isJoined;

    return Container(
      margin: const EdgeInsets.fromLTRB(16, 12, 16, 6),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColor.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColor.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(6),
                    decoration: BoxDecoration(
                      color: AppColor.secondaryLight,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Icon(
                      Icons.groups_rounded,
                      size: 16,
                      color: AppColor.secondary,
                    ),
                  ),
                  const SizedBox(width: 8),
                  const Text(
                    'Detail Ajakan Nongki',
                    style: TextStyle(
                      fontSize: 12.5,
                      fontWeight: FontWeight.w800,
                      color: AppColor.textPrimary,
                    ),
                  ),
                ],
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3.5),
                decoration: BoxDecoration(
                  color: isFull ? AppColor.dangerLight : AppColor.surfaceGreen,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                    color: isFull ? AppColor.danger : AppColor.primary,
                    width: 0.8,
                  ),
                ),
                child: Text(
                  isFull
                      ? 'Kuota Penuh'
                      : '${participants.length}/$maxParticipants Peserta',
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    color: isFull ? AppColor.danger : AppColor.primary,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),

          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Icon(
                Icons.calendar_month_rounded,
                size: 15,
                color: AppColor.primary,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  meetupDate,
                  style: const TextStyle(
                    fontSize: 12.5,
                    fontWeight: FontWeight.w700,
                    color: AppColor.textPrimary,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),

          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Icon(
                Icons.local_fire_department_rounded,
                size: 15,
                color: AppColor.secondary,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  activity,
                  style: const TextStyle(
                    fontSize: 12.5,
                    fontWeight: FontWeight.w700,
                    color: AppColor.textPrimary,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),

          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Icon(
                Icons.location_on_rounded,
                size: 15,
                color: AppColor.textSecondary,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  '${feed['spotName']} • ${feed['spotLocation'] ?? 'Bandung'}',
                  style: const TextStyle(
                    fontSize: 12,
                    color: AppColor.textSecondary,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),

          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: participants.map((p) {
              final isMe = p == 'Kamu';
              return Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: isMe ? AppColor.surfaceGreen : Colors.white,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                    color: isMe ? AppColor.primary : AppColor.border,
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      isMe ? Icons.check_circle_rounded : Icons.person_rounded,
                      size: 12,
                      color: isMe ? AppColor.primary : AppColor.textSecondary,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      p,
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: isMe ? FontWeight.w800 : FontWeight.w600,
                        color: isMe ? AppColor.primary : AppColor.textDark,
                      ),
                    ),
                  ],
                ),
              );
            }).toList(),
          ),
          const SizedBox(height: 12),

          SizedBox(
            width: double.infinity,
            height: 40,
            child: ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                elevation: 0,
                backgroundColor: isJoined
                    ? AppColor.surfaceLight
                    : (isFull ? AppColor.borderLight : AppColor.primary),
                foregroundColor: isJoined
                    ? AppColor.textDark
                    : (isFull ? AppColor.textMuted : Colors.white),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                  side: isJoined
                      ? const BorderSide(color: AppColor.border)
                      : BorderSide.none,
                ),
              ),
              onPressed: isFull
                  ? null
                  : () => controller.toggleJoinAjakan(feedId),
              icon: Icon(
                isJoined
                    ? Icons.check_circle_rounded
                    : Icons.group_add_rounded,
                size: 17,
                color: isJoined
                    ? AppColor.primary
                    : (isFull ? AppColor.textMuted : Colors.white),
              ),
              label: Text(
                isJoined
                    ? 'Sudah Bergabung (Ketuk untuk Batal)'
                    : (isFull ? 'Kuota Nongki Penuh' : 'Ikut Nongkrong Bareng'),
                style: const TextStyle(
                  fontSize: 12.5,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final commentCtrl = TextEditingController();
    final int feedId = feed['id'] as int;
    final bool isLiked = feed['isLiked'] as bool? ?? false;
    final int likes = feed['likes'] as int? ?? 0;
    final List comments = feed['comments'] as List? ?? [];
    final bool isAjakan = feed['type'] == 'ajakan';

    void submitQuickComment() {
      if (commentCtrl.text.trim().isNotEmpty) {
        controller.addComment(feedId, commentCtrl.text);
        commentCtrl.clear();
        FocusScope.of(context).unfocus();
      }
    }

    return Container(
      margin: const EdgeInsets.only(bottom: 22),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(
          color: isAjakan ? AppColor.secondary.withValues(alpha: 0.3) : AppColor.border,
          width: isAjakan ? 1.5 : 1.0,
        ),
        boxShadow: [
          BoxShadow(
            color: AppColor.textPrimary.withValues(alpha: 0.08),
            blurRadius: 18,
            offset: const Offset(0, 5),
            spreadRadius: 0,
          ),
          BoxShadow(
            color: AppColor.textPrimary.withValues(alpha: 0.02),
            blurRadius: 4,
            offset: const Offset(0, 1),
            spreadRadius: 0,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: isAjakan ? AppColor.secondaryLight : AppColor.surfaceLight,
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: isAjakan ? AppColor.secondary.withValues(alpha: 0.4) : AppColor.border,
                    ),
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    feed['userInitial'] as String? ?? 'U',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w800,
                      color: isAjakan ? AppColor.secondary : AppColor.primary,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Flexible(
                            child: Text(
                              feed['userName'] as String? ?? 'Pengunjung',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontSize: 14.5,
                                fontWeight: FontWeight.w800,
                                color: AppColor.textPrimary,
                              ),
                            ),
                          ),
                          const SizedBox(width: 4),
                          Icon(
                            isAjakan ? Icons.stars_rounded : Icons.verified_rounded,
                            size: 15,
                            color: isAjakan ? AppColor.secondary : AppColor.primary,
                          ),
                        ],
                      ),
                      const SizedBox(height: 2),
                      Row(
                        children: [
                          Text(
                            feed['userHandle'] as String? ?? '@user',
                            style: const TextStyle(
                              fontSize: 11.5,
                              color: AppColor.textSecondary,
                            ),
                          ),
                          const SizedBox(width: 6),
                          const Text('•', style: TextStyle(color: AppColor.textMuted, fontSize: 11)),
                          const SizedBox(width: 6),
                          Text(
                            feed['timeAgo'] as String? ?? '',
                            style: const TextStyle(
                              fontSize: 11.5,
                              color: AppColor.textMuted,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  decoration: BoxDecoration(
                    color: isAjakan ? AppColor.secondaryLight : AppColor.surfaceLight,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(
                      color: isAjakan ? AppColor.secondary.withValues(alpha: 0.3) : AppColor.border,
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        isAjakan ? Icons.groups_rounded : Icons.coffee_rounded,
                        size: 13,
                        color: isAjakan ? AppColor.secondary : AppColor.primary,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        isAjakan ? 'Ajakan Nongki' : (feed['spotName'] as String? ?? 'Spot'),
                        style: TextStyle(
                          fontSize: 11.5,
                          fontWeight: FontWeight.w700,
                          color: isAjakan ? AppColor.secondary : AppColor.primary,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 6),
                GestureDetector(
                  onTap: () => _confirmDelete(context, feedId),
                  child: Container(
                    padding: const EdgeInsets.all(6),
                    decoration: BoxDecoration(
                      color: AppColor.dangerLight,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Icon(
                      Icons.delete_outline_rounded,
                      size: 16,
                      color: AppColor.danger,
                    ),
                  ),
                ),
              ],
            ),
          ),

          ClipRRect(
            child: _buildFeedImage(feed['image'] as String? ?? ''),
          ),

          if (isAjakan) _buildAjakanBox(context),

          Padding(
            padding: const EdgeInsets.fromLTRB(16, 10, 16, 8),
            child: Row(
              children: [
                GestureDetector(
                  onTap: () => controller.toggleLike(feedId),
                  behavior: HitTestBehavior.opaque,
                  child: Row(
                    children: [
                      Icon(
                        isLiked ? Icons.favorite_rounded : Icons.favorite_border_rounded,
                        size: 22,
                        color: isLiked ? AppColor.danger : AppColor.textSecondary,
                      ),
                      const SizedBox(width: 6),
                      Text(
                        '$likes',
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                          color: isLiked ? AppColor.danger : AppColor.textDark,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 20),

                GestureDetector(
                  onTap: () => CommentsSheet.show(context, feed, controller),
                  behavior: HitTestBehavior.opaque,
                  child: Row(
                    children: [
                      const Icon(
                        Icons.chat_bubble_outline_rounded,
                        size: 20,
                        color: AppColor.textSecondary,
                      ),
                      const SizedBox(width: 6),
                      Text(
                        '${comments.length}',
                        style: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                          color: AppColor.textDark,
                        ),
                      ),
                    ],
                  ),
                ),
                const Spacer(),

                if (!isAjakan)
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3.5),
                    decoration: BoxDecoration(
                      color: AppColor.warningYellow,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.star_rounded, size: 15, color: AppColor.warning),
                        const SizedBox(width: 3),
                        Text(
                          '${feed['rating'] ?? 5.0}',
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w800,
                            color: AppColor.warningText,
                          ),
                        ),
                      ],
                    ),
                  )
                else
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3.5),
                    decoration: BoxDecoration(
                      color: AppColor.surfaceLight,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.coffee_outlined, size: 13, color: AppColor.primary),
                        const SizedBox(width: 4),
                        Text(
                          feed['spotName'] as String? ?? 'Cafe',
                          style: const TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                            color: AppColor.primary,
                          ),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
          ),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                RichText(
                  text: TextSpan(
                    style: const TextStyle(fontSize: 13, height: 1.45, color: AppColor.textBody),
                    children: [
                      TextSpan(
                        text: '${feed['userName']} ',
                        style: const TextStyle(fontWeight: FontWeight.w800, color: AppColor.textPrimary),
                      ),
                      TextSpan(text: feed['caption'] as String? ?? ''),
                    ],
                  ),
                ),
                const SizedBox(height: 6),
                Wrap(
                  spacing: 6,
                  children: ((feed['tags'] as List? ?? [])).map((t) {
                    return Text(
                      t.toString(),
                      style: TextStyle(
                        fontSize: 11.5,
                        fontWeight: FontWeight.w700,
                        color: isAjakan ? AppColor.secondary : AppColor.primary,
                      ),
                    );
                  }).toList(),
                ),
              ],
            ),
          ),

          if (comments.isNotEmpty) ...[
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
              child: GestureDetector(
                onTap: () => CommentsSheet.show(context, feed, controller),
                child: Text(
                  'Lihat semua ${comments.length} komentar...',
                  style: const TextStyle(
                    fontSize: 12,
                    color: AppColor.textSecondary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 0),
              child: RichText(
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                text: TextSpan(
                  style: const TextStyle(fontSize: 12, color: AppColor.textDark),
                  children: [
                    TextSpan(
                      text: '${comments.last['userName']} ',
                      style: const TextStyle(fontWeight: FontWeight.w700, color: AppColor.textHeading),
                    ),
                    TextSpan(text: comments.last['text'] as String? ?? ''),
                  ],
                ),
              ),
            ),
          ],

          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
            child: Row(
              children: [
                Expanded(
                  child: Container(
                    decoration: BoxDecoration(
                      color: AppColor.surface,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: AppColor.border),
                    ),
                    padding: const EdgeInsets.symmetric(horizontal: 14),
                    child: TextField(
                      controller: commentCtrl,
                      decoration: InputDecoration(
                        hintText: isAjakan ? 'Tanya atau konfirmasi kehadiran...' : 'Tulis komentar singkat...',
                        hintStyle: const TextStyle(fontSize: 12, color: AppColor.textMuted),
                        border: InputBorder.none,
                        isDense: true,
                        contentPadding: const EdgeInsets.symmetric(vertical: 9),
                      ),
                      onSubmitted: (_) => submitQuickComment(),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                GestureDetector(
                  onTap: submitQuickComment,
                  child: Container(
                    padding: const EdgeInsets.all(9),
                    decoration: BoxDecoration(
                      color: isAjakan ? AppColor.secondary : AppColor.primary,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.arrow_upward_rounded, size: 16, color: Colors.white),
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
