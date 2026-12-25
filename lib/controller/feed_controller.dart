import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pnongki/controller/profile_controller.dart';
import 'package:pnongki/services/api_service.dart';
import 'package:pnongki/utilities/color.dart';

class FeedController extends GetxController {
  final RxString activeFilter = 'Semua'.obs;
  final List<String> filterOptions = const ['Semua', 'Ajakan Nongki', 'Cerita & Review'];
  final RxBool isLoading = false.obs;
  final RxList<Map<String, dynamic>> feeds = <Map<String, dynamic>>[].obs;
  final Set<int> _likedIds = <int>{};
  final Set<int> _deletedIds = <int>{};

  @override
  void onInit() {
    super.onInit();
    fetchFeeds();
  }

  String _currentUserName() {
    if (Get.isRegistered<ProfileController>()) {
      final name = Get.find<ProfileController>().user['name']?.toString().trim();
      if (name != null && name.isNotEmpty) return name;
    }
    return 'Ilham TioLoyo';
  }

  Map<String, dynamic> _mapFeed(Map<String, dynamic> raw) {
    final id = (raw['id'] as num?)?.toInt() ?? 0;
    final participants = (raw['participants'] as List?)
            ?.map((e) => e.toString())
            .toList() ??
        <String>[];
    final rawComments = (raw['comments'] as List?) ?? [];
    final comments = rawComments.whereType<Map>().map((c) {
      final cm = Map<String, dynamic>.from(c);
      final name = cm['userName']?.toString() ?? 'Pengunjung';
      return <String, dynamic>{
        'id': (cm['id'] as num?)?.toInt() ?? 0,
        'userName': name,
        'userInitial': cm['userInitial']?.toString() ??
            (name.isNotEmpty ? name[0].toUpperCase() : 'U'),
        'text': cm['text']?.toString() ?? '',
        'timeAgo': ApiService.formatTimeAgo(cm['createdAt']?.toString()),
      };
    }).toList();

    final userName = raw['userName']?.toString() ?? 'Pengunjung';

    return <String, dynamic>{
      'id': id,
      'type': raw['type']?.toString() ?? 'story',
      'userName': userName,
      'userInitial': raw['userInitial']?.toString() ??
          (userName.isNotEmpty ? userName[0].toUpperCase() : 'U'),
      'userHandle': raw['userHandle']?.toString() ?? '@user',
      'userBadge': raw['userBadge']?.toString() ?? 'Member',
      'timeAgo': ApiService.formatTimeAgo(raw['createdAt']?.toString()),
      'spotName': raw['spotName']?.toString() ?? 'Cafe',
      'spotLocation': raw['spotLocation']?.toString() ?? 'Bandung',
      'spotCategory': raw['spotCategory']?.toString() ?? 'Coffee Shop',
      'rating': (raw['rating'] as num?)?.toDouble(),
      'meetupDate': raw['meetupDate']?.toString(),
      'activity': raw['activity']?.toString(),
      'maxParticipants': (raw['maxParticipants'] as num?)?.toInt() ?? 5,
      'participants': participants,
      'isJoined': participants.contains('Kamu'),
      'caption': raw['caption']?.toString() ?? '',
      'tags': (raw['tags'] as List?)?.map((e) => e.toString()).toList() ?? <String>[],
      'image': raw['image']?.toString() ??
          'https://images.unsplash.com/photo-1501339847302-ac426a4a7cbb?w=800',
      'likes': (raw['likes'] as num?)?.toInt() ?? 0,
      'isLiked': _likedIds.contains(id),
      'comments': comments,
    };
  }

  Future<void> fetchFeeds() async {
    isLoading.value = true;
    try {
      final data = await ApiService.get('/feeds');
      if (data is List) {
        final mapped = data
            .whereType<Map>()
            .map((raw) => _mapFeed(Map<String, dynamic>.from(raw)))
            .where((f) => !_deletedIds.contains(f['id'] as int))
            .toList();
        feeds.assignAll(mapped);
      }
    } catch (_) {
    } finally {
      isLoading.value = false;
    }
  }

  List<Map<String, dynamic>> get filteredFeeds {
    if (activeFilter.value == 'Ajakan Nongki') {
      return feeds.where((f) => f['type'] == 'ajakan').toList();
    } else if (activeFilter.value == 'Cerita & Review') {
      return feeds.where((f) => f['type'] != 'ajakan').toList();
    }
    return feeds.toList();
  }

  void setFilter(String filter) {
    activeFilter.value = filter;
  }

  Future<void> toggleLike(int feedId) async {
    final index = feeds.indexWhere((f) => f['id'] == feedId);
    if (index == -1) return;

    final feed = Map<String, dynamic>.from(feeds[index]);
    final wasLiked = feed['isLiked'] as bool? ?? false;
    final nextLiked = !wasLiked;

    if (nextLiked) {
      _likedIds.add(feedId);
    } else {
      _likedIds.remove(feedId);
    }
    feed['isLiked'] = nextLiked;
    feed['likes'] = ((feed['likes'] as int? ?? 0) + (nextLiked ? 1 : -1)).clamp(0, 999999);
    feeds[index] = feed;

    try {
      final res = await ApiService.post('/feeds/$feedId/like', {
        'increment': nextLiked,
      });
      if (res is Map && res['likes'] != null) {
        final curIdx = feeds.indexWhere((f) => f['id'] == feedId);
        if (curIdx != -1) {
          final updated = Map<String, dynamic>.from(feeds[curIdx]);
          updated['likes'] = (res['likes'] as num).toInt();
          feeds[curIdx] = updated;
        }
      }
    } catch (_) {}
  }

  Future<void> toggleJoinAjakan(int feedId) async {
    final index = feeds.indexWhere((f) => f['id'] == feedId);
    if (index == -1) return;

    final feed = Map<String, dynamic>.from(feeds[index]);
    final participants = List<String>.from(feed['participants'] as List? ?? []);
    final maxParticipants = feed['maxParticipants'] as int? ?? 5;
    final bool isJoined = feed['isJoined'] as bool? ?? false;

    if (!isJoined && participants.length >= maxParticipants) {
      Get.snackbar(
        'Kuota Penuh',
        'Mohon maaf, kuota peserta ajakan nongkrong ini sudah penuh ($maxParticipants orang).',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: AppColor.warningLight,
        colorText: AppColor.warningText,
        duration: const Duration(seconds: 2),
      );
      return;
    }

    if (isJoined) {
      participants.remove('Kamu');
      feed['isJoined'] = false;
    } else {
      participants.add('Kamu');
      feed['isJoined'] = true;
    }
    feed['participants'] = participants;
    feeds[index] = feed;

    try {
      final res = await ApiService.post('/feeds/$feedId/join', {
        'participantName': 'Kamu',
      });
      if (res is Map) {
        final serverParticipants = (res['participants'] as List?)
                ?.map((e) => e.toString())
                .toList() ??
            participants;
        final curIdx = feeds.indexWhere((f) => f['id'] == feedId);
        if (curIdx != -1) {
          final updated = Map<String, dynamic>.from(feeds[curIdx]);
          updated['participants'] = serverParticipants;
          updated['isJoined'] = serverParticipants.contains('Kamu');
          feeds[curIdx] = updated;
        }
      }

      if (isJoined) {
        Get.snackbar(
          'Batal Bergabung',
          'Kamu telah membatalkan keikutsertaan di ajakan nongki ini.',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: AppColor.surfaceLight,
          colorText: AppColor.textDark,
          duration: const Duration(seconds: 2),
        );
      } else {
        Get.snackbar(
          'Berhasil Bergabung! 🎉',
          'Kamu bergabung di ajakan nongki ${feed['spotName']}. Sampai ketemu di lokasi!',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: AppColor.surfaceLight,
          colorText: AppColor.primary,
          icon: const Icon(Icons.check_circle_rounded, color: AppColor.primary),
          duration: const Duration(seconds: 3),
        );
      }
    } catch (e) {
      await fetchFeeds();
      Get.snackbar(
        'Gagal Memproses',
        e.toString().replaceFirst('Exception: ', ''),
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: AppColor.dangerLight,
        colorText: AppColor.danger,
        duration: const Duration(seconds: 2),
      );
    }
  }

  Future<void> addComment(int feedId, String text, [String? userName]) async {
    final trimmed = text.trim();
    if (trimmed.isEmpty) return;

    final author = (userName != null && userName.trim().isNotEmpty)
        ? userName.trim()
        : _currentUserName();

    final index = feeds.indexWhere((f) => f['id'] == feedId);
    if (index == -1) return;

    try {
      final res = await ApiService.post('/feeds/$feedId/comments', {
        'userName': author,
        'text': trimmed,
      });

      final curIdx = feeds.indexWhere((f) => f['id'] == feedId);
      if (curIdx != -1) {
        final feed = Map<String, dynamic>.from(feeds[curIdx]);
        final comments = List<Map<String, dynamic>>.from(feed['comments'] as List);

        if (res is Map) {
          final name = res['userName']?.toString() ?? author;
          comments.add({
            'id': (res['id'] as num?)?.toInt() ?? DateTime.now().millisecondsSinceEpoch,
            'userName': name,
            'userInitial': res['userInitial']?.toString() ??
                (name.isNotEmpty ? name[0].toUpperCase() : 'U'),
            'text': res['text']?.toString() ?? trimmed,
            'timeAgo': ApiService.formatTimeAgo(res['createdAt']?.toString()),
          });
        } else {
          comments.add({
            'id': DateTime.now().millisecondsSinceEpoch,
            'userName': author,
            'userInitial': author.isNotEmpty ? author[0].toUpperCase() : 'U',
            'text': trimmed,
            'timeAgo': 'Baru saja',
          });
        }

        feed['comments'] = comments;
        feeds[curIdx] = feed;
      }
    } catch (_) {
      Get.snackbar(
        'Gagal Mengirim Komentar',
        'Periksa koneksi internet dan coba lagi.',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: AppColor.dangerLight,
        colorText: AppColor.danger,
        duration: const Duration(seconds: 2),
      );
    }
  }

  Future<bool> createPost({
    required String spotName,
    String spotCategory = 'Coffee Shop',
    String spotLocation = 'Bandung',
    required double rating,
    required String caption,
    required String image,
    List<String> tags = const [],
  }) async {
    final userName = _currentUserName();
    final handle = '@${userName.toLowerCase().replaceAll(RegExp(r'\s+'), '')}';
    final isNetworkImage = image.startsWith('http://') || image.startsWith('https://');
    final isSmallDataUri = image.startsWith('data:image') && image.length <= 80000;
    final serverImage = (isNetworkImage || isSmallDataUri)
        ? image
        : 'https://images.unsplash.com/photo-1501339847302-ac426a4a7cbb?w=800';
    final postTags = tags.isNotEmpty
        ? tags
        : ['#${spotName.replaceAll(' ', '')}', '#pNongki', '#NongkiSeru'];

    try {
      final res = await ApiService.post('/feeds', {
        'type': 'story',
        'userName': userName,
        'userHandle': handle,
        'userBadge': 'Penjelajah',
        'spotName': spotName,
        'spotLocation': spotLocation,
        'spotCategory': spotCategory,
        'rating': rating,
        'caption': caption.trim(),
        'tags': postTags,
        'image': serverImage,
      });

      if (res is Map) {
        final mapped = _mapFeed(Map<String, dynamic>.from(res));
        if (!isNetworkImage && image.isNotEmpty) {
          mapped['image'] = image;
        }
        feeds.insert(0, mapped);
      } else {
        await fetchFeeds();
      }
      return true;
    } catch (e) {
      Get.snackbar(
        'Gagal Mempublikasikan',
        e.toString().replaceFirst('Exception: ', ''),
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: AppColor.dangerLight,
        colorText: AppColor.danger,
        duration: const Duration(seconds: 3),
      );
      return false;
    }
  }

  Future<bool> createAjakan({
    required String spotName,
    String spotLocation = 'Bandung',
    String spotCategory = 'Cafe & Workspace',
    required String meetupDate,
    required String activity,
    required int maxParticipants,
    required String caption,
    String image = '',
    List<String> tags = const [],
  }) async {
    final userName = _currentUserName();
    final handle = '@${userName.toLowerCase().replaceAll(RegExp(r'\s+'), '')}';
    final isNetworkImage = image.startsWith('http://') || image.startsWith('https://');
    final isSmallDataUri = image.startsWith('data:image') && image.length <= 80000;
    final serverImage = (isNetworkImage || isSmallDataUri)
        ? image
        : 'https://images.unsplash.com/photo-1554118811-1e0d58224f24?w=800';
    final postTags = tags.isNotEmpty
        ? tags
        : ['#AjakNongki', '#${spotName.replaceAll(' ', '')}', '#pNongki'];

    try {
      final res = await ApiService.post('/feeds', {
        'type': 'ajakan',
        'userName': userName,
        'userHandle': handle,
        'userBadge': 'Komunitas Host',
        'spotName': spotName,
        'spotLocation': spotLocation,
        'spotCategory': spotCategory,
        'meetupDate': meetupDate,
        'activity': activity,
        'maxParticipants': maxParticipants,
        'participants': <String>['Kamu'],
        'caption': caption.trim(),
        'tags': postTags,
        'image': serverImage,
      });

      if (res is Map) {
        final mapped = _mapFeed(Map<String, dynamic>.from(res));
        if (!isNetworkImage && image.isNotEmpty) {
          mapped['image'] = image;
        }
        feeds.insert(0, mapped);
      } else {
        await fetchFeeds();
      }
      return true;
    } catch (e) {
      Get.snackbar(
        'Gagal Membuat Ajakan',
        e.toString().replaceFirst('Exception: ', ''),
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: AppColor.dangerLight,
        colorText: AppColor.danger,
        duration: const Duration(seconds: 3),
      );
      return false;
    }
  }

  Future<void> deleteFeed(int feedId) async {
    _deletedIds.add(feedId);
    feeds.removeWhere((f) => f['id'] == feedId);

    if (ApiService.authToken != null && ApiService.authToken!.isNotEmpty) {
      try {
        await ApiService.delete('/feeds/$feedId');
      } catch (_) {}
    }

    Get.snackbar(
      'Postingan Dihapus',
      'Postingan telah dihapus dari feeds.',
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: AppColor.surfaceLight,
      colorText: AppColor.textDark,
      duration: const Duration(seconds: 2),
    );
  }
}
