import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pnongki/utilities/color.dart';

class FeedController extends GetxController {
  final RxString activeFilter = 'Semua'.obs;
  final List<String> filterOptions = const ['Semua', 'Ajakan Nongki', 'Cerita & Review'];

  final RxList<Map<String, dynamic>> feeds = <Map<String, dynamic>>[
    {
      'id': 101,
      'type': 'ajakan',
      'userName': 'Muhammad',
      'userInitial': 'm',
      'userHandle': '@muh',
      'userBadge': 'Komunitas Host',
      'timeAgo': '10 menit lalu',
      'spotName': 'Sejiwa Coffee',
      'spotLocation': 'Jl. Progo No. 15, Bandung',
      'spotCategory': 'Cafe & Workspace',
      'meetupDate': 'Hari Ini, 16:30 WIB',
      'activity': 'Nugas Bareng Skripsi & Diskusi Portofolio',
      'maxParticipants': 5,
      'participants': <String>['Huda', 'Dewo', 'Aul'],
      'isJoined': false,
      'caption': 'Sore ini ada yang mau nugas bareng di Sejiwa Coffee? Meja outdoor lantai 2 udah aman, colokan banyak dan wifi kenceng. Yang mau sharing skripsi atau santai ngopi bareng langsung join aja yaa!',
      'tags': ['#AjakNongki', '#NugasBareng', '#SejiwaCoffee'],
      'image': 'https://images.unsplash.com/photo-1554118811-1e0d58224f24?w=800',
      'likes': 42,
      'isLiked': false,
      'comments': <Map<String, dynamic>>[
        {
          'id': 1001,
          'userName': 'Tio',
          'userInitial': 't',
          'text': 'Aku ikutan join ya kak! Otw dari kampus jam 16.40 🙌',
          'timeAgo': '5 menit lalu',
        },
      ],
    },
    {
      'id': 1,
      'type': 'story',
      'userName': 'Ilham',
      'userInitial': 'I',
      'userHandle': '@ilhamgans',
      'userBadge': 'Top Foodie',
      'timeAgo': '25 menit lalu',
      'spotName': 'Kopi Tuku',
      'spotLocation': 'Bandung',
      'spotCategory': 'Coffee Shop',
      'rating': 4.9,
      'caption':
          'Sore-sore mampir ke Tuku, kopi susu tetangga emang ga pernah gagal! Suasananya selalu hangat dan baristanya ramah banget. Wajib coba roti bakar keju nya juga guys',
      'tags': ['#KopiTuku', '#NongkiBandung', '#KopiSusu'],
      'image':
          'https://images.unsplash.com/photo-1501339847302-ac426a4a7cbb?w=800',
      'likes': 38,
      'isLiked': true,
      'comments': <Map<String, dynamic>>[
        {
          'id': 101,
          'userName': 'Huda',
          'userInitial': 'H',
          'text': 'Setuju banget! Roti cokelatnya juga mantap parah 🙌',
          'timeAgo': '15 menit lalu',
        },
        {
          'id': 102,
          'userName': 'TioLoyo',
          'userInitial': 't',
          'text': 'Bisa buat nugas ga ya kak? Colokannya banyak ga?',
          'timeAgo': '5 menit lalu',
        },
      ],
    },
    {
      'id': 102,
      'type': 'ajakan',
      'userName': 'Fidel',
      'userInitial': 'F',
      'userHandle': '@fidelpus',
      'userBadge': 'Boardgame Master',
      'timeAgo': '1 jam lalu',
      'spotName': 'Tempat Nongkrong',
      'spotLocation': 'Dago Atas, Bandung',
      'spotCategory': 'Rooftop Cafe',
      'meetupDate': 'Besok Malam, 19:30 WIB',
      'activity': 'Mabar Boardgame & Ngopi Udara Sejuk',
      'maxParticipants': 6,
      'participants': <String>['Dimas Anggara', 'Reza Gunawan', 'Kamu'],
      'isJoined': true,
      'caption': 'Besok malam ada yang mau main Catan / Werewolf santai sambil nikmatin view malam Bandung dari Dago? Open buat pemula, nanti kita ajarin bareng-bareng!',
      'tags': ['#AjakNongki', '#BoardgameBandung', '#NongkiDago'],
      'image': 'https://images.unsplash.com/photo-1517248135467-4c7edcad34c4?w=800',
      'likes': 56,
      'isLiked': true,
      'comments': <Map<String, dynamic>>[
        {
          'id': 1002,
          'userName': 'Kael',
          'userInitial': 'k',
          'text': 'Seru nih! Boleh bawa cemilan dari luar ga ya?',
          'timeAgo': '30 menit lalu',
        },
      ],
    },
    {
      'id': 2,
      'type': 'story',
      'userName': 'Laksamana',
      'userInitial': 'l',
      'userHandle': '@laksagans',
      'userBadge': 'Coffee Hunter',
      'timeAgo': '2 jam lalu',
      'spotName': 'Sejiwa Coffee',
      'spotLocation': 'Bandung',
      'spotCategory': 'Cafe & Workspace',
      'rating': 4.8,
      'caption':
          'Tempat pelarian terbaik pas lagi deadline skripsi. Colokan tiap meja ada, wifi kenceng 50Mbps, dan playlist lagunya pas banget buat fokus ngetik',
      'tags': ['#SejiwaCoffee', '#TempatNugas', '#WorkFromCafe'],
      'image':
          'https://images.unsplash.com/photo-1554118811-1e0d58224f24?w=800',
      'likes': 56,
      'isLiked': false,
      'comments': <Map<String, dynamic>>[
        {
          'id': 201,
          'userName': 'Aul Dhiya',
          'userInitial': 'A',
          'text': 'Spot favorit lantai 2 deket kaca, view nya juara kalo sore!',
          'timeAgo': '1 jam lalu',
        },
      ],
    },
    {
      'id': 3,
      'type': 'story',
      'userName': 'Huda',
      'userInitial': 'H',
      'userHandle': '@hudatrr',
      'userBadge': 'Penjelajah',
      'timeAgo': 'Kemarin',
      'spotName': 'Tempat Nongkrong',
      'spotLocation': 'Bandung',
      'spotCategory': 'Cafe & Hangout',
      'rating': 4.7,
      'caption':
          'First time kesini bareng temen-temen kampus, outdoor areanya adem banget banyak pohon rindang. Mocktail berry-nya seger pol wajib pesen!',
      'tags': ['#HiddenGem', '#OutdoorCafe', '#NongkiSeru'],
      'image':
          'https://images.unsplash.com/photo-1445116572660-236099ec97a0?w=800',
      'likes': 29,
      'isLiked': false,
      'comments': <Map<String, dynamic>>[
        {
          'id': 301,
          'userName': 'Dewo',
          'userInitial': 'd',
          'text': 'Kalo malem ada live music nya ga kak?',
          'timeAgo': 'Kemarin',
        },
      ],
    },
  ].obs;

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

  void toggleLike(int feedId) {
    final index = feeds.indexWhere((f) => f['id'] == feedId);
    if (index != -1) {
      final feed = Map<String, dynamic>.from(feeds[index]);
      final isLiked = feed['isLiked'] as bool? ?? false;
      feed['isLiked'] = !isLiked;
      feed['likes'] = (feed['likes'] as int? ?? 0) + (isLiked ? -1 : 1);
      feeds[index] = feed;
    }
  }

  void toggleJoinAjakan(int feedId) {
    final index = feeds.indexWhere((f) => f['id'] == feedId);
    if (index == -1) return;

    final feed = Map<String, dynamic>.from(feeds[index]);
    final participants = List<String>.from(feed['participants'] as List? ?? []);
    final maxParticipants = feed['maxParticipants'] as int? ?? 5;
    final bool isJoined = feed['isJoined'] as bool? ?? false;

    if (isJoined) {
      participants.remove('Kamu');
      feed['isJoined'] = false;
      feed['participants'] = participants;
      feeds[index] = feed;

      Get.snackbar(
        'Batal Bergabung',
        'Kamu telah membatalkan keikutsertaan di ajakan nongki ini.',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: AppColor.surfaceLight,
        colorText: AppColor.textDark,
        duration: const Duration(seconds: 2),
      );
    } else {
      if (participants.length >= maxParticipants) {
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

      participants.add('Kamu');
      feed['isJoined'] = true;
      feed['participants'] = participants;
      feeds[index] = feed;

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
  }

  void addComment(int feedId, String text, [String userName = 'Kamu']) {
    if (text.trim().isEmpty) return;

    final index = feeds.indexWhere((f) => f['id'] == feedId);
    if (index != -1) {
      final feed = Map<String, dynamic>.from(feeds[index]);
      final comments = List<Map<String, dynamic>>.from(feed['comments'] as List);

      comments.add({
        'id': DateTime.now().millisecondsSinceEpoch,
        'userName': userName,
        'userInitial': userName.isNotEmpty ? userName[0].toUpperCase() : 'U',
        'text': text.trim(),
        'timeAgo': 'Baru saja',
      });

      feed['comments'] = comments;
      feeds[index] = feed;
    }
  }

  void createPost({
    required String spotName,
    String spotCategory = 'Coffee Shop',
    required double rating,
    required String caption,
    required String image,
    List<String> tags = const [],
  }) {
    final newPost = <String, dynamic>{
      'id': DateTime.now().millisecondsSinceEpoch,
      'type': 'story',
      'userName': 'Fathan Nugraha',
      'userInitial': 'F',
      'userHandle': '@fathannongki',
      'userBadge': 'Penjelajah',
      'timeAgo': 'Baru saja',
      'spotName': spotName,
      'spotLocation': 'Bandung',
      'spotCategory': spotCategory,
      'rating': rating,
      'caption': caption,
      'tags': tags.isNotEmpty ? tags : ['#pNongki', '#NongkiSeru'],
      'image': image.isNotEmpty
          ? image
          : 'https://images.unsplash.com/photo-1501339847302-ac426a4a7cbb?w=800',
      'likes': 1,
      'isLiked': true,
      'comments': <Map<String, dynamic>>[],
    };

    feeds.insert(0, newPost);
  }

  void createAjakan({
    required String spotName,
    String spotLocation = 'Bandung',
    String spotCategory = 'Coffee Shop',
    required String meetupDate,
    required String activity,
    required int maxParticipants,
    required String caption,
    String image = '',
    List<String> tags = const [],
  }) {
    final newAjakan = <String, dynamic>{
      'id': DateTime.now().millisecondsSinceEpoch,
      'type': 'ajakan',
      'userName': 'Fathan Nugraha',
      'userInitial': 'F',
      'userHandle': '@fathannongki',
      'userBadge': 'Komunitas Host',
      'timeAgo': 'Baru saja',
      'spotName': spotName,
      'spotLocation': spotLocation,
      'spotCategory': spotCategory,
      'meetupDate': meetupDate,
      'activity': activity,
      'maxParticipants': maxParticipants,
      'participants': <String>['Kamu'],
      'isJoined': true,
      'caption': caption,
      'tags': tags.isNotEmpty ? tags : ['#AjakNongki', '#pNongki'],
      'image': image.isNotEmpty
          ? image
          : 'https://images.unsplash.com/photo-1554118811-1e0d58224f24?w=800',
      'likes': 1,
      'isLiked': true,
      'comments': <Map<String, dynamic>>[],
    };

    feeds.insert(0, newAjakan);
  }
}
