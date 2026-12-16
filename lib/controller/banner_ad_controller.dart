import 'dart:async';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pnongki/routes/route_name.dart';
import 'package:pnongki/widgets/tambah_tempat_sheet.dart';

class BannerAdController extends GetxController {
  final RxInt currentAdIndex = 0.obs;
  late final PageController pageController;
  Timer? _autoPlayTimer;

  final List<Map<String, dynamic>> bannerAds = [
    {
      'id': 'telu_promo',
      'tag': 'PROMO SPESIAL TEL-U',
      'sponsor': 'IKLAN',
      'title': 'Diskon 30% Nongki Nugas',
      'desc': 'Tunjukkan KTM di 15+ coffee shop mitra pNongki Bandung',
      'gradient': const [
        Color(0xFF0F472A),
        Color(0xFF0D5C35),
        Color(0xFF0A4025),
      ],
      'icon': Icons.discount_rounded,
      'cta': 'Klaim Promo',
      'action': 'explore',
    },
    {
      'id': 'weekend_event',
      'tag': 'EVENT AKHIR PEKAN',
      'sponsor': 'SPONSORED',
      'title': 'Acoustic Night & Art Market',
      'desc': 'Sabtu malam @ Sejiwa Coffee Bandung • Masuk Gratis!',
      'gradient': const [
        Color(0xFF1E1B4B),
        Color(0xFF2E2A72),
        Color(0xFF17153B),
      ],
      'icon': Icons.music_note_rounded,
      'cta': 'Lihat Event',
      'action': 'explore',
    },
    {
      'id': 'mitra_kafe',
      'tag': 'GABUNG MITRA KAFE',
      'sponsor': 'IKLAN MITRA',
      'title': 'Punya Kafe Baru di Bandung?',
      'desc': 'Daftarkan kafenmu gratis & raih ribuan anak muda nongki!',
      'gradient': const [
        Color(0xFF0F172A),
        Color(0xFF1E293B),
        Color(0xFF0A0F1D),
      ],
      'icon': Icons.storefront_rounded,
      'cta': 'Daftar Gratis',
      'action': 'tambah_mitra',
    },
    {
      'id': 'happy_hour',
      'tag': 'HAPPY HOUR SUNSET',
      'sponsor': 'PROMO',
      'title': 'Cashback 50% Sunset Nongki',
      'desc': 'Setiap Jumat - Minggu jam 16.00 - 19.00 WIB via QRIS',
      'gradient': const [
        Color(0xFF451A03),
        Color(0xFF78350F),
        Color(0xFF321200),
      ],
      'icon': Icons.coffee_rounded,
      'cta': 'Cek Tempat',
      'action': 'explore',
    },
  ];

  @override
  void onInit() {
    super.onInit();
    pageController = PageController();
    _startTimer();
  }

  void _startTimer() {
    _autoPlayTimer?.cancel();
    if (bannerAds.length <= 1) return;
    _autoPlayTimer = Timer.periodic(const Duration(seconds: 4), (timer) {
      if (!pageController.hasClients) return;
      final nextPage = (currentAdIndex.value + 1) % bannerAds.length;
      pageController.animateToPage(
        nextPage,
        duration: const Duration(milliseconds: 450),
        curve: Curves.easeInOutCubic,
      );
    });
  }

  void onPageChanged(int index) {
    currentAdIndex.value = index;
  }

  void goToPage(int index) {
    if (!pageController.hasClients) return;
    _autoPlayTimer?.cancel();
    pageController.animateToPage(
      index,
      duration: const Duration(milliseconds: 350),
      curve: Curves.easeInOut,
    );
    _startTimer();
  }

  void handleAdAction(BuildContext context, Map<String, dynamic> ad) {
    final action = ad['action'] as String? ?? 'explore';
    if (action == 'explore') {
      Get.toNamed(RouteName.explorePage);
    } else if (action == 'tambah_mitra') {
      TambahTempatSheet.show(context);
    } else {
      Get.toNamed(RouteName.explorePage);
    }
  }

  @override
  void onClose() {
    _autoPlayTimer?.cancel();
    pageController.dispose();
    super.onClose();
  }
}

