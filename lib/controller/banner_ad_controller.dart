import 'dart:async';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pnongki/routes/route_name.dart';
import 'package:pnongki/services/api_service.dart';
import 'package:pnongki/utilities/color.dart';
import 'package:pnongki/widgets/tambah_tempat_sheet.dart';

class BannerAdController extends GetxController {
  final RxInt currentAdIndex = 0.obs;
  final RxBool isLoading = false.obs;
  final RxList<Map<String, dynamic>> bannerAds = <Map<String, dynamic>>[].obs;
  late final PageController pageController;
  Timer? _autoPlayTimer;

  @override
  void onInit() {
    super.onInit();
    pageController = PageController();
    fetchBanners();
  }

  Future<void> fetchBanners() async {
    isLoading.value = true;
    try {
      final data = await ApiService.get('/banners?activeOnly=true');
      if (data is List) {
        final mapped = data.map((raw) {
          final item = Map<String, dynamic>.from(raw as Map);
          final rawColors = (item['gradientColors'] as List?)
                  ?.map((c) => ApiService.parseHexColor(c.toString(), AppColor.primary))
                  .toList() ??
              <Color>[];
          final gradient = rawColors.length >= 2
              ? rawColors
              : <Color>[AppColor.primary, AppColor.primaryDark];

          return <String, dynamic>{
            'id': item['slug']?.toString() ?? '${item['id']}',
            'tag': item['tag']?.toString() ?? 'PROMO',
            'sponsor': item['sponsor']?.toString() ?? 'IKLAN',
            'title': item['title']?.toString() ?? '',
            'desc': item['desc']?.toString() ?? '',
            'gradient': gradient,
            'icon': ApiService.mapIconName(item['iconName']?.toString()),
            'cta': item['cta']?.toString() ?? 'Lihat',
            'action': item['action']?.toString() ?? 'explore',
          };
        }).toList();
        bannerAds.assignAll(mapped);
        if (currentAdIndex.value >= bannerAds.length) {
          currentAdIndex.value = 0;
        }
        _startTimer();
      }
    } catch (_) {
    } finally {
      isLoading.value = false;
    }
  }

  void _startTimer() {
    _autoPlayTimer?.cancel();
    if (bannerAds.length <= 1) return;
    _autoPlayTimer = Timer.periodic(const Duration(seconds: 4), (timer) {
      if (!pageController.hasClients || bannerAds.length <= 1) return;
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
