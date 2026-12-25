import 'package:get/get.dart';
import 'package:pnongki/services/api_service.dart';

class SpotController extends GetxController {
  final RxList<Map<String, dynamic>> spots = <Map<String, dynamic>>[].obs;
  final RxBool isLoading = false.obs;
  final RxString errorMessage = ''.obs;
  final Set<int> _favoriteIds = <int>{};

  @override
  void onInit() {
    super.onInit();
    fetchSpots();
  }

  Future<void> fetchSpots() async {
    isLoading.value = true;
    errorMessage.value = '';
    try {
      final data = await ApiService.get('/spots');
      if (data is List) {
        final mapped = data.map((raw) {
          final item = Map<String, dynamic>.from(raw as Map);
          final id = (item['id'] as num?)?.toInt() ?? 0;
          final image = item['image']?.toString() ?? '';
          final rawGallery = (item['gallery'] as List?)
                  ?.map((e) => e.toString())
                  .where((e) => e.isNotEmpty)
                  .toList() ??
              <String>[];
          final gallery = rawGallery.isNotEmpty
              ? rawGallery
              : (image.isNotEmpty ? <String>[image] : <String>[]);
          final facilities = (item['facilities'] as List?)
                  ?.map((e) => e.toString())
                  .toList() ??
              <String>[];
          final signatureMenu = (item['signatureMenu'] as List?)
                  ?.whereType<Map>()
                  .map((m) => Map<String, dynamic>.from(m))
                  .toList() ??
              <Map<String, dynamic>>[];

          return <String, dynamic>{
            'id': id,
            'name': item['name']?.toString() ?? '',
            'category': item['category']?.toString() ?? 'Coffee Shop',
            'highlight': item['highlight']?.toString() ?? '',
            'description': item['description']?.toString() ?? '',
            'location': item['location']?.toString() ?? 'Bandung',
            'address': item['address']?.toString() ?? '',
            'lat': (item['lat'] as num?)?.toDouble() ?? -6.914744,
            'lng': (item['lng'] as num?)?.toDouble() ?? 107.60981,
            'rating': (item['rating'] as num?)?.toDouble() ?? 4.5,
            'reviewsCount': (item['reviewsCount'] as num?)?.toInt() ?? 0,
            'priceRange': item['priceRange']?.toString() ?? '',
            'openHours': item['openHours']?.toString() ?? '',
            'image': image,
            'gallery': gallery,
            'facilities': facilities,
            'signatureMenu': signatureMenu,
            'isFeatured': item['isFeatured'] == true,
            'isFavorite': _favoriteIds.contains(id),
          };
        }).toList();
        spots.assignAll(mapped);
      }
    } catch (e) {
      errorMessage.value = e.toString().replaceFirst('Exception: ', '');
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> toggleFavorite(int index) async {
    if (index < 0 || index >= spots.length) return;
    final spot = Map<String, dynamic>.from(spots[index]);
    final id = (spot['id'] as num?)?.toInt() ?? 0;
    final nextFav = !(spot['isFavorite'] as bool? ?? false);
    spot['isFavorite'] = nextFav;
    if (nextFav) {
      _favoriteIds.add(id);
    } else {
      _favoriteIds.remove(id);
    }
    spots[index] = spot;

    if (ApiService.authToken != null && ApiService.authToken!.isNotEmpty) {
      try {
        await ApiService.post('/spots/$id/bookmark', {});
      } catch (_) {}
    }
  }
}
