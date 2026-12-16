import 'dart:async';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pnongki/controller/spot_controller.dart';
import 'package:pnongki/utilities/color.dart';

class DetailController extends GetxController {
  final SpotController spotController = Get.find<SpotController>();

  final RxMap<String, dynamic> spot = <String, dynamic>{}.obs;
  final RxInt selectedDepartureIndex = 0.obs;
  final RxInt activeImageIndex = 0.obs;
  late final PageController imagePageController;
  Timer? _imageCarouselTimer;

  final List<Map<String, dynamic>> departurePoints = const [
    {
      'name': 'Telkom University (Gerbang Utama)',
      'zone': 'Dayeuhkolot / Bojongsoang',
      'icon': Icons.school_rounded,
    },
    {
      'name': 'Stasiun Bandung (Pintu Hall)',
      'zone': 'Kebon Jeruk / Pusat Kota',
      'icon': Icons.train_rounded,
    },
    {
      'name': 'Stasiun Kiaracondong',
      'zone': 'Kiaracondong / Bandung Timur',
      'icon': Icons.directions_transit_rounded,
    },
    {
      'name': 'Terminal Leuwipanjang',
      'zone': 'Bojongloa Kidul / Bandung Selatan',
      'icon': Icons.directions_bus_rounded,
    },
    {
      'name': 'Dipatiukur (Depan Unpad)',
      'zone': 'Coblong / Bandung Utara',
      'icon': Icons.account_balance_rounded,
    },
    {
      'name': 'Simpang Dago',
      'zone': 'Dago / Coblong',
      'icon': Icons.traffic_rounded,
    },
  ];

  @override
  void onInit() {
    super.onInit();
    imagePageController = PageController();
    final args = Get.arguments;
    if (args is Map<String, dynamic>) {
      spot.assignAll(args);
    } else if (spotController.spots.isNotEmpty) {
      spot.assignAll(spotController.spots.first);
    }

    final galleryList = (spot['gallery'] as List<dynamic>?) ?? [];
    if (galleryList.length > 1) {
      startAutoCarousel(galleryList.length);
    }
  }

  void startAutoCarousel(int totalImages) {
    _imageCarouselTimer?.cancel();
    if (totalImages <= 1) return;
    _imageCarouselTimer = Timer.periodic(const Duration(seconds: 4), (timer) {
      if (!imagePageController.hasClients) return;
      final nextPage = (activeImageIndex.value + 1) % totalImages;
      imagePageController.animateToPage(
        nextPage,
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOutCubic,
      );
    });
  }

  void stopAutoCarousel() {
    _imageCarouselTimer?.cancel();
  }

  void previousImage(int totalImages) {
    if (!imagePageController.hasClients || totalImages <= 1) return;
    _imageCarouselTimer?.cancel();
    final prevPage = (activeImageIndex.value - 1 + totalImages) % totalImages;
    imagePageController.animateToPage(
      prevPage,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
    startAutoCarousel(totalImages);
  }

  void nextImage(int totalImages) {
    if (!imagePageController.hasClients || totalImages <= 1) return;
    _imageCarouselTimer?.cancel();
    final nextPage = (activeImageIndex.value + 1) % totalImages;
    imagePageController.animateToPage(
      nextPage,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
    startAutoCarousel(totalImages);
  }

  void setSpot(Map<String, dynamic> newSpot) {
    spot.assignAll(newSpot);
  }

  void setDepartureIndex(int index) {
    selectedDepartureIndex.value = index;
  }

  void setImageIndex(int index) {
    activeImageIndex.value = index;
  }

  bool get isFavorite {
    final cur = spotController.spots.firstWhere(
      (s) => s['id'] == spot['id'],
      orElse: () => spot,
    );
    return cur['isFavorite'] == true;
  }

  void toggleFavorite() {
    final idx = spotController.spots.indexWhere((s) => s['id'] == spot['id']);
    if (idx != -1) {
      spotController.toggleFavorite(idx);
      spot['isFavorite'] = spotController.spots[idx]['isFavorite'];
      spot.refresh();
    }
  }

  Map<String, dynamic> get currentTransitRoute {
    final spotName = spot['name'] as String? ?? 'Tempat Nongki';
    final depIndex = selectedDepartureIndex.value;
    final titik = departurePoints[depIndex]['name'] as String;

    if (depIndex == 0) {
      return {
        'totalTime': '30 - 40 Menit',
        'totalCost': 'Rp 8.000',
        'distance': '8.5 km',
        'transits': 1,
        'steps': [
          {
            'type': 'walk',
            'title': 'Jalan kaki ke Halte Luar Telkom University',
            'desc': 'Jalan sekitar 60 meter keluar dari pos satpam gerbang utama.',
            'time': '3 Menit',
            'badge': 'Jalan Santai',
            'badgeColor': AppColor.textSecondary,
          },
          {
            'type': 'bus',
            'title': 'Naik Trans Metro Pasundan (TMP) Koridor 4D',
            'desc': 'Naik bus arah Leuwipanjang / BEC. Turun di Halte Simpang Buah Batu / BKR.',
            'time': '18 Menit',
            'fare': 'Rp 4.900 (Tap E-Money / QRIS)',
            'badge': 'Bus TMP 4D',
            'badgeColor': AppColor.primary,
          },
          {
            'type': 'angkot',
            'title': 'Oper Angkot Hijau-Strip Kuning (04 Buahbatu - Dago)',
            'desc': 'Naik dari seberang Halte Simpang, minta turun tepat di seberang $spotName.',
            'time': '12 Menit',
            'fare': 'Rp 4.000 (Tunai)',
            'badge': 'Angkot 04',
            'badgeColor': AppColor.warningDark,
          },
          {
            'type': 'finish',
            'title': 'Sampai di $spotName',
            'desc': 'Lokasi tujuan berada di sisi jalan. Selamat nongki!',
            'time': 'Tiba',
            'badge': 'Tujuan Kamu',
            'badgeColor': AppColor.textPrimary,
          },
        ],
      };
    } else if (depIndex == 1) {
      return {
        'totalTime': '20 - 25 Menit',
        'totalCost': 'Rp 5.000',
        'distance': '4.2 km',
        'transits': 0,
        'steps': [
          {
            'type': 'walk',
            'title': 'Keluar Pintu Utara Stasiun Bandung',
            'desc': 'Menuju ke Jalan Kebon Kawung / Halte Stasiun.',
            'time': '2 Menit',
            'badge': 'Jalan Kaki',
            'badgeColor': AppColor.textSecondary,
          },
          {
            'type': 'angkot',
            'title': 'Naik Angkot St. Hall - Sadang Serang (Hijau Polos)',
            'desc': 'Naik langsung tanpa oper transit. Beri tahu supir untuk turun di dekat $spotName.',
            'time': '18 Menit',
            'fare': 'Rp 5.000 (Uang Pas)',
            'badge': 'Angkot Hijau',
            'badgeColor': AppColor.warningDark,
          },
          {
            'type': 'finish',
            'title': 'Sampai di $spotName',
            'desc': 'Tepat di seberang halte penurunan.',
            'time': 'Tiba',
            'badge': 'Tujuan',
            'badgeColor': AppColor.textPrimary,
          },
        ],
      };
    } else if (depIndex == 2) {
      return {
        'totalTime': '35 - 45 Menit',
        'totalCost': 'Rp 9.000',
        'distance': '7.8 km',
        'transits': 1,
        'steps': [
          {
            'type': 'walk',
            'title': 'Jalan ke Pintu Keluar Barat Kiaracondong',
            'desc': 'Menuju ke Jl. Ibrahim Adjie.',
            'time': '4 Menit',
            'badge': 'Jalan Kaki',
            'badgeColor': AppColor.textSecondary,
          },
          {
            'type': 'angkot',
            'title': 'Naik Angkot 08 (Cicaheum - Leuwipanjang)',
            'desc': 'Turun di Perempatan Jl. Gatot Subroto.',
            'time': '16 Menit',
            'fare': 'Rp 4.000',
            'badge': 'Angkot 08',
            'badgeColor': AppColor.warningDark,
          },
          {
            'type': 'bus',
            'title': 'Oper Feeder TMB / Angkot 01A',
            'desc': 'Lanjut perjalanan hingga simpang lokasi $spotName.',
            'time': '15 Menit',
            'fare': 'Rp 5.000',
            'badge': 'Feeder TMB',
            'badgeColor': AppColor.primary,
          },
          {
            'type': 'finish',
            'title': 'Tiba di $spotName',
            'desc': 'Jalan 20 meter menuju pintu masuk.',
            'time': 'Tiba',
            'badge': 'Tujuan',
            'badgeColor': AppColor.textPrimary,
          },
        ],
      };
    } else if (depIndex == 3) {
      return {
        'totalTime': '30 - 35 Menit',
        'totalCost': 'Rp 4.900',
        'distance': '6.4 km',
        'transits': 0,
        'steps': [
          {
            'type': 'walk',
            'title': 'Menuju Shelter Bus Dalam Terminal',
            'desc': 'Pilih jalur Bus Trans Metro Pasundan (TMP) Koridor 2.',
            'time': '3 Menit',
            'badge': 'Jalan Kaki',
            'badgeColor': AppColor.textSecondary,
          },
          {
            'type': 'bus',
            'title': 'Naik Bus TMP Koridor 2 (Leuwipanjang - Dago)',
            'desc': 'Bus AC berkapasitas besar. Turun di Halte terdekat dari $spotName.',
            'time': '25 Menit',
            'fare': 'Rp 4.900 (Kartu E-Money)',
            'badge': 'Bus TMP AC',
            'badgeColor': AppColor.primary,
          },
          {
            'type': 'finish',
            'title': 'Tiba di $spotName',
            'desc': 'Jalan kaki santai 50m ke pintu masuk kafe.',
            'time': 'Tiba',
            'badge': 'Tujuan',
            'badgeColor': AppColor.textPrimary,
          },
        ],
      };
    } else {
      return {
        'totalTime': '15 - 20 Menit',
        'totalCost': 'Rp 4.000',
        'distance': '3.5 km',
        'transits': 0,
        'steps': [
          {
            'type': 'walk',
            'title': 'Menuju ke Pangkalan / Simpang $titik',
            'desc': 'Tunggu angkot arah kota.',
            'time': '2 Menit',
            'badge': 'Jalan Kaki',
            'badgeColor': AppColor.textSecondary,
          },
          {
            'type': 'angkot',
            'title': 'Naik Angkot Kalapa - Dago (Hijau Oranye)',
            'desc': 'Turun tepat di depan gang / jalan masuk $spotName.',
            'time': '15 Menit',
            'fare': 'Rp 4.000 (Tunai)',
            'badge': 'Angkot Dago',
            'badgeColor': AppColor.warningDark,
          },
          {
            'type': 'finish',
            'title': 'Tiba di $spotName',
            'desc': 'Kafe terlihat jelas di samping jalan.',
            'time': 'Tiba',
            'badge': 'Tujuan',
            'badgeColor': AppColor.textPrimary,
          },
        ],
      };
    }
  }

  @override
  void onClose() {
    _imageCarouselTimer?.cancel();
    imagePageController.dispose();
    super.onClose();
  }
}

