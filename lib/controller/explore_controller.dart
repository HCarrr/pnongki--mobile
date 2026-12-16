import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pnongki/controller/spot_controller.dart';

class ExploreController extends GetxController {
  final SpotController spotController = Get.find<SpotController>();
  final TextEditingController searchController = TextEditingController();

  final RxString searchQuery = ''.obs;
  final RxString selectedCategory = 'Semua'.obs;

  final List<String> categories = const [
    'Semua',
    'Coffee Shop',
    'Cafe & Workspace',
    'Cafe & Hangout',
    'Restoran',
    'Outdoor',
  ];

  @override
  void onInit() {
    super.onInit();
    searchController.addListener(() {
      searchQuery.value = searchController.text.trim();
    });
  }

  @override
  void onClose() {
    searchController.dispose();
    super.onClose();
  }

  void selectCategory(String category) {
    selectedCategory.value = category;
  }

  void clearSearch() {
    searchController.clear();
    searchQuery.value = '';
  }

  List<Map<String, dynamic>> get filteredSpots {
    final query = searchQuery.value.toLowerCase();
    final category = selectedCategory.value;

    return spotController.spots.where((spot) {
      final name = (spot['name'] as String? ?? '').toLowerCase();
      final location = (spot['location'] as String? ?? '').toLowerCase();
      final spotCat = spot['category'] as String? ?? '';

      final matchesQuery = query.isEmpty || name.contains(query) || location.contains(query);
      final matchesCategory = category == 'Semua' || spotCat == category;

      return matchesQuery && matchesCategory;
    }).toList();
  }
}

