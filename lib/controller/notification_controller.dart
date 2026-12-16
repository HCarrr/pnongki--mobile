import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pnongki/utilities/color.dart';

class NotificationController extends GetxController {
  final RxString selectedFilter = 'Semua'.obs;

  final RxList<Map<String, dynamic>> notifications = <Map<String, dynamic>>[
    {
      'id': 1,
      'title': 'Diskon 20% Kopi Tetangga!',
      'message': 'Tunjukkan aplikasi pNongki di Kopi Tuku Citarum hari ini untuk klaim promo spesial mahasiswa.',
      'time': '15 menit lalu',
      'category': 'Promo',
      'icon': Icons.local_offer_rounded,
      'iconColor': AppColor.secondary,
      'iconBg': AppColor.secondaryLight,
    },
    {
      'id': 2,
      'title': 'Menu Baru di Sejiwa Coffee',
      'message': 'Sejiwa Coffee merilis varian Cold Brew Seasonal dan pastry hangat. Cek spot ini sekarang!',
      'time': '2 jam lalu',
      'category': 'Info',
      'icon': Icons.coffee_rounded,
      'iconColor': AppColor.primary,
      'iconBg': AppColor.surfaceGreen,
    },
    {
      'id': 3,
      'title': 'Komentar Baru di Feeds',
      'message': 'Nadia Safitri membalas ulasanmu di Kopi Tuku: "Setuju banget, donat kampoengnya juga enak!"',
      'time': '5 jam lalu',
      'category': 'Aktivitas',
      'icon': Icons.chat_bubble_outline_rounded,
      'iconColor': AppColor.info,
      'iconBg': AppColor.infoLight,
    },
    {
      'id': 4,
      'title': 'Live Acoustic Malam Ini 🎸',
      'message': 'Tempat Nongki Rooftop Dago mengadakan live music acoustic mulai pukul 19.30 WIB.',
      'time': 'Kemarin',
      'category': 'Info',
      'icon': Icons.music_note_rounded,
      'iconColor': AppColor.purple,
      'iconBg': AppColor.purpleLight,
    },
    {
      'id': 5,
      'title': 'Pengajuan Mitra Diterima',
      'message': 'Formulir pendaftaran tempat usahamu telah diterima dan sedang dalam tahap verifikasi kurator.',
      'time': '2 hari lalu',
      'category': 'Aktivitas',
      'icon': Icons.storefront_rounded,
      'iconColor': AppColor.primary,
      'iconBg': AppColor.surfaceGreen,
    },
    {
      'id': 6,
      'title': 'Selamat Datang di pNongki!',
      'message': 'Mulai jelajahi berbagai kafe, hidden gem, dan spot nugas ternyaman di sekeliling Bandung.',
      'time': '3 hari lalu',
      'category': 'Info',
      'icon': Icons.celebration_rounded,
      'iconColor': AppColor.sky,
      'iconBg': AppColor.skyLight,
    },
  ].obs;

  final List<String> filters = const ['Semua', 'Promo', 'Aktivitas', 'Info'];

  List<Map<String, dynamic>> get filteredNotifications {
    if (selectedFilter.value == 'Semua') {
      return notifications;
    }
    return notifications
        .where((n) => n['category'] == selectedFilter.value)
        .toList();
  }

  void setFilter(String filter) {
    selectedFilter.value = filter;
  }
}
