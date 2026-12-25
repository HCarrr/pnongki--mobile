import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:get/get.dart';
import 'package:latlong2/latlong.dart';
import 'package:pnongki/controller/spot_controller.dart';
import 'package:pnongki/services/api_service.dart';
import 'package:pnongki/utilities/color.dart';

class DetailController extends GetxController {
  final SpotController spotController = Get.find<SpotController>();

  final RxMap<String, dynamic> spot = <String, dynamic>{}.obs;
  final RxInt selectedDepartureIndex = 0.obs;
  final RxInt activeImageIndex = 0.obs;
  final RxBool isLoadingDeparture = false.obs;
  final RxBool showRouteOverlay = false.obs;
  late final PageController imagePageController;
  final MapController mapController = MapController();
  Timer? _imageCarouselTimer;

  final RxList<Map<String, dynamic>> departurePoints = <Map<String, dynamic>>[
    {
      'id': 0,
      'name': 'Telkom University (Gerbang Utama)',
      'zone': 'Dayeuhkolot / Bojongsoang',
      'icon': Icons.school_rounded,
      'lat': -6.973007,
      'lng': 107.630428,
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
        },
        {
          'type': 'bus',
          'title': 'Naik Trans Metro Pasundan (TMP) Koridor 4D',
          'desc': 'Naik bus arah Leuwipanjang / BEC. Turun di Halte Simpang Buah Batu / BKR.',
          'time': '18 Menit',
          'fare': 'Rp 4.900 (Tap E-Money / QRIS)',
          'badge': 'Bus TMP 4D',
        },
      ],
    },
  ].obs;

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

    fetchDeparturePoints();
  }

  Future<void> refreshDetail() async {
    await spotController.fetchSpots();
    final id = (spot['id'] as num?)?.toInt();
    if (id != null && id > 0) {
      final updated = spotController.spots.firstWhereOrNull((s) => s['id'] == id);
      if (updated != null) {
        spot.assignAll(updated);
      }
    }
    await fetchDeparturePoints();
  }

  Future<void> fetchDeparturePoints() async {
    isLoadingDeparture.value = true;
    try {
      final data = await ApiService.get('/departure-points');
      if (data is List && data.isNotEmpty) {
        final mapped = data.map((raw) {
          final item = Map<String, dynamic>.from(raw as Map);
          final rawSteps = (item['steps'] as List?)
                  ?.whereType<Map>()
                  .map((s) => Map<String, dynamic>.from(s))
                  .toList() ??
              <Map<String, dynamic>>[];

          return <String, dynamic>{
            'id': (item['id'] as num?)?.toInt() ?? 0,
            'name': item['name']?.toString() ?? '',
            'zone': item['zone']?.toString() ?? '',
            'icon': ApiService.mapIconName(item['iconName']?.toString()),
            'lat': (item['lat'] as num?)?.toDouble() ?? -6.914744,
            'lng': (item['lng'] as num?)?.toDouble() ?? 107.60981,
            'totalTime': item['totalTime']?.toString() ?? '20 - 30 Menit',
            'totalCost': item['totalCost']?.toString() ?? 'Rp 5.000',
            'distance': item['distance']?.toString() ?? '5 km',
            'transits': (item['transits'] as num?)?.toInt() ?? 0,
            'steps': rawSteps,
          };
        }).toList();

        departurePoints.assignAll(mapped);
        if (selectedDepartureIndex.value >= departurePoints.length) {
          selectedDepartureIndex.value = 0;
        }
      }
    } catch (_) {
    } finally {
      isLoadingDeparture.value = false;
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

  Color _stepBadgeColor(String type) {
    switch (type) {
      case 'bus':
        return AppColor.primary;
      case 'angkot':
        return AppColor.warningDark;
      case 'finish':
        return AppColor.textPrimary;
      default:
        return AppColor.textSecondary;
    }
  }

  Map<String, dynamic> get currentTransitRoute {
    final spotName = spot['name'] as String? ?? 'Tempat Nongki';
    if (departurePoints.isEmpty) {
      return {
        'totalTime': '-',
        'totalCost': '-',
        'distance': '-',
        'transits': 0,
        'steps': <Map<String, dynamic>>[],
      };
    }

    final safeIdx = selectedDepartureIndex.value.clamp(0, departurePoints.length - 1);
    final selected = departurePoints[safeIdx];
    final rawSteps = (selected['steps'] as List?) ?? [];

    final steps = rawSteps.map((s) {
      final map = Map<String, dynamic>.from(s as Map);
      final type = map['type']?.toString() ?? 'walk';
      final result = <String, dynamic>{
        'type': type,
        'title': map['title']?.toString() ?? '',
        'desc': map['desc']?.toString() ?? '',
        'time': map['time']?.toString() ?? '',
        'badge': map['badge']?.toString() ?? 'Transit',
        'badgeColor': _stepBadgeColor(type),
      };
      if (map['fare'] != null && map['fare'].toString().isNotEmpty) {
        result['fare'] = map['fare'].toString();
      }
      return result;
    }).toList();

    final hasFinish = steps.isNotEmpty && steps.last['type'] == 'finish';
    if (!hasFinish) {
      steps.add({
        'type': 'finish',
        'title': 'Sampai di $spotName',
        'desc': 'Lokasi tujuan berada di dekat titik turun. Selamat nongki!',
        'time': 'Tiba',
        'badge': 'Tujuan Kamu',
        'badgeColor': AppColor.textPrimary,
      });
    }

    return {
      'totalTime': selected['totalTime']?.toString() ?? '-',
      'totalCost': selected['totalCost']?.toString() ?? '-',
      'distance': selected['distance']?.toString() ?? '-',
      'transits': (selected['transits'] as num?)?.toInt() ?? 0,
      'steps': steps,
    };
  }

  LatLng get spotLatLng {
    final lat = (spot['lat'] as num?)?.toDouble() ?? -6.914744;
    final lng = (spot['lng'] as num?)?.toDouble() ?? 107.60981;
    return LatLng(lat, lng);
  }

  LatLng get departureLatLng {
    if (departurePoints.isEmpty) {
      return const LatLng(-6.973007, 107.630428);
    }
    final safeIdx = selectedDepartureIndex.value.clamp(0, departurePoints.length - 1);
    final selected = departurePoints[safeIdx];
    final lat = (selected['lat'] as num?)?.toDouble() ?? -6.973007;
    final lng = (selected['lng'] as num?)?.toDouble() ?? 107.630428;
    return LatLng(lat, lng);
  }

  void zoomIn() {
    try {
      final nextZoom = (mapController.camera.zoom + 1.0).clamp(10.0, 18.0);
      mapController.move(mapController.camera.center, nextZoom);
    } catch (_) {}
  }

  void zoomOut() {
    try {
      final nextZoom = (mapController.camera.zoom - 1.0).clamp(10.0, 18.0);
      mapController.move(mapController.camera.center, nextZoom);
    } catch (_) {}
  }

  void focusOnSpot() {
    showRouteOverlay.value = false;
    try {
      mapController.move(spotLatLng, 16.0);
    } catch (_) {}
  }

  void fitRouteBounds() {
    showRouteOverlay.value = true;
    try {
      final bounds = LatLngBounds.fromPoints([spotLatLng, departureLatLng]);
      mapController.fitCamera(
        CameraFit.bounds(
          bounds: bounds,
          padding: const EdgeInsets.all(52),
        ),
      );
    } catch (_) {}
  }

  @override
  void onClose() {
    _imageCarouselTimer?.cancel();
    imagePageController.dispose();
    mapController.dispose();
    super.onClose();
  }
}
