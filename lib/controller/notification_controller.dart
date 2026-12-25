import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pnongki/services/api_service.dart';
import 'package:pnongki/utilities/color.dart';

class NotificationController extends GetxController {
  final RxString selectedFilter = 'Semua'.obs;
  final RxBool isLoading = false.obs;
  final RxList<Map<String, dynamic>> notifications = <Map<String, dynamic>>[].obs;

  final List<String> filters = const ['Semua', 'Promo', 'Aktivitas', 'Info'];

  @override
  void onInit() {
    super.onInit();
    fetchNotifications();
  }

  Future<void> fetchNotifications() async {
    isLoading.value = true;
    try {
      final data = await ApiService.get('/notifications?activeOnly=true');
      if (data is List) {
        final mapped = data.map((raw) {
          final item = Map<String, dynamic>.from(raw as Map);
          final category = item['category']?.toString() ?? 'Info';
          final iconName = item['iconName']?.toString() ?? 'notifications';
          final colors = _resolveColors(category, iconName);

          return <String, dynamic>{
            'id': (item['id'] as num?)?.toInt() ?? 0,
            'title': item['title']?.toString() ?? '',
            'message': item['message']?.toString() ?? '',
            'time': ApiService.formatTimeAgo(item['createdAt']?.toString()),
            'category': category,
            'icon': ApiService.mapIconName(iconName),
            'iconColor': colors.$1,
            'iconBg': colors.$2,
          };
        }).toList();
        notifications.assignAll(mapped);
      }
    } catch (_) {
    } finally {
      isLoading.value = false;
    }
  }

  (Color, Color) _resolveColors(String category, String iconName) {
    final normalizedIcon = iconName.toLowerCase();
    if (normalizedIcon.contains('music')) {
      return (AppColor.purple, AppColor.purpleLight);
    }
    if (normalizedIcon.contains('celebration')) {
      return (AppColor.sky, AppColor.skyLight);
    }
    switch (category) {
      case 'Promo':
        return (AppColor.secondary, AppColor.secondaryLight);
      case 'Aktivitas':
        return (AppColor.info, AppColor.infoLight);
      default:
        return (AppColor.primary, AppColor.surfaceGreen);
    }
  }

  List<Map<String, dynamic>> get filteredNotifications {
    if (selectedFilter.value == 'Semua') {
      return notifications.toList();
    }
    return notifications
        .where((n) => n['category'] == selectedFilter.value)
        .toList();
  }

  void setFilter(String filter) {
    selectedFilter.value = filter;
  }
}
