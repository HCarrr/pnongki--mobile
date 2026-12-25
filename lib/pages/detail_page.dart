import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:get/get.dart';
import 'package:pnongki/controller/detail_controller.dart';
import 'package:pnongki/utilities/color.dart';

class DetailPage extends StatelessWidget {
  const DetailPage({super.key});

  void _showPilihTitikKeberangkatanModal(BuildContext context, DetailController ctrl) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (ctx) {
        return Container(
          padding: const EdgeInsets.fromLTRB(24, 20, 24, 30),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
            boxShadow: [
              BoxShadow(
                color: AppColor.shadow.withValues(alpha: 0.15),
                blurRadius: 30,
                offset: const Offset(0, -6),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 44,
                  height: 4.5,
                  decoration: BoxDecoration(
                    color: AppColor.borderLight,
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
              const SizedBox(height: 18),
              Row(
                children: const [
                  Icon(Icons.directions_transit_rounded,
                      color: AppColor.primary, size: 24),
                  SizedBox(width: 10),
                  Text(
                    'Pilih Titik Keberangkatan',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w800,
                      color: AppColor.textPrimary,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              const Text(
                'Rute angkot & bus umum akan disesuaikan otomatis dengan titik yang kamu pilih.',
                style: TextStyle(fontSize: 12.5, color: AppColor.textSecondary),
              ),
              const SizedBox(height: 16),
              Flexible(
                child: ListView.separated(
                  shrinkWrap: true,
                  physics: const BouncingScrollPhysics(),
                  itemCount: ctrl.departurePoints.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 8),
                  itemBuilder: (context, index) {
                    final titik = ctrl.departurePoints[index];
                    return Obx(() {
                      final isSelected = ctrl.selectedDepartureIndex.value == index;
                      return GestureDetector(
                        onTap: () {
                          ctrl.setDepartureIndex(index);
                          Navigator.pop(ctx);
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 16, vertical: 12),
                          decoration: BoxDecoration(
                            color: isSelected
                                ? AppColor.surfaceGreen
                                : Colors.white,
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(
                              color: isSelected
                                  ? AppColor.primary
                                  : AppColor.border,
                              width: isSelected ? 1.5 : 1,
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: AppColor.textPrimary
                                    .withValues(alpha: 0.04),
                                blurRadius: 8,
                                offset: const Offset(0, 2),
                              ),
                            ],
                          ),
                          child: Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.all(9),
                                decoration: BoxDecoration(
                                  color: isSelected
                                      ? AppColor.primary
                                      : AppColor.surfaceLight,
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Icon(
                                  titik['icon'] as IconData,
                                  size: 18,
                                  color: isSelected
                                      ? Colors.white
                                      : AppColor.textDark,
                                ),
                              ),
                              const SizedBox(width: 14),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      titik['name'] as String,
                                      style: TextStyle(
                                        fontSize: 13.5,
                                        fontWeight: FontWeight.w700,
                                        color: isSelected
                                            ? AppColor.primary
                                            : AppColor.textHeading,
                                      ),
                                    ),
                                    const SizedBox(height: 2),
                                    Text(
                                      titik['zone'] as String,
                                      style: const TextStyle(
                                        fontSize: 11.5,
                                        color: AppColor.textSecondary,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              if (isSelected)
                                const Icon(
                                  Icons.check_circle_rounded,
                                  color: AppColor.primary,
                                  size: 20,
                                ),
                            ],
                          ),
                        ),
                      );
                    });
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final DetailController ctrl = Get.put(DetailController());

    return Scaffold(
      backgroundColor: Colors.white,
      body: Obx(() {
        final spot = ctrl.spot;
        final spotName = spot['name'] as String? ?? 'Spot Nongki';
        final spotCategory = spot['category'] as String? ?? 'Cafe';
        final spotAddress = spot['address'] as String? ?? spot['location'] ?? 'Bandung';
        final spotRating = spot['rating'] ?? 4.8;
        final reviewsCount = spot['reviewsCount'] ?? 180;
        final priceRange = spot['priceRange'] as String? ?? 'Rp 20.000 - Rp 45.000';
        final openHours = spot['openHours'] as String? ?? '08.00 - 23.00 WIB';
        final description = spot['description'] as String? ?? 'Tempat nongkrong asik & nyaman.';
        final highlight = spot['highlight'] as String? ?? 'Cocok nugas • Suasana nyaman • WiFi kencang';
        final facilities = (spot['facilities'] as List<dynamic>?) ??
            ['WiFi Kencang', 'Colokan Meja', 'Area AC', 'Outdoor Cozy', 'Musholla'];
        final signatureMenu = (spot['signatureMenu'] as List<dynamic>?) ?? [];
        final gallery = (spot['gallery'] as List<dynamic>?) ?? [spot['image'] as String? ?? ''];

        final rute = ctrl.currentTransitRoute;

        return RefreshIndicator(
          color: AppColor.primary,
          backgroundColor: Colors.white,
          onRefresh: () => ctrl.refreshDetail(),
          child: CustomScrollView(
            physics: const AlwaysScrollableScrollPhysics(
              parent: BouncingScrollPhysics(),
            ),
            slivers: [
            SliverAppBar(
              expandedHeight: 310,
              pinned: true,
              backgroundColor: Colors.white,
              elevation: 0,
              leading: Padding(
                padding: const EdgeInsets.all(8.0),
                child: GestureDetector(
                  onTap: () => Get.back(),
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.92),
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.15),
                          blurRadius: 10,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: const Icon(
                      Icons.arrow_back_rounded,
                      color: AppColor.textPrimary,
                      size: 20,
                    ),
                  ),
                ),
              ),
              actions: [
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: GestureDetector(
                    onTap: () => ctrl.toggleFavorite(),
                    child: Container(
                      padding: const EdgeInsets.all(9),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.92),
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.15),
                            blurRadius: 10,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: Icon(
                        ctrl.isFavorite ? Icons.favorite_rounded : Icons.favorite_border_rounded,
                        color: ctrl.isFavorite ? AppColor.danger : AppColor.textPrimary,
                        size: 20,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
              ],
              flexibleSpace: FlexibleSpaceBar(
                background: Stack(
                  fit: StackFit.expand,
                  children: [
                    PageView.builder(
                      controller: ctrl.imagePageController,
                      itemCount: gallery.length,
                      onPageChanged: (idx) => ctrl.setImageIndex(idx),
                      itemBuilder: (context, index) {
                        return Image.network(
                          gallery[index] as String,
                          fit: BoxFit.cover,
                          errorBuilder: (_, __, ___) => Container(
                            color: AppColor.surfaceLight,
                            child: const Center(
                              child: Icon(Icons.image_not_supported, color: AppColor.textMuted),
                            ),
                          ),
                        );
                      },
                    ),
                    Positioned.fill(
                      child: Container(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              Colors.black.withValues(alpha: 0.4),
                              Colors.transparent,
                              Colors.black.withValues(alpha: 0.65),
                            ],
                          ),
                        ),
                      ),
                    ),

                    if (gallery.length > 1) ...[
                      Positioned(
                        left: 14,
                        top: 0,
                        bottom: 0,
                        child: Center(
                          child: GestureDetector(
                            onTap: () => ctrl.previousImage(gallery.length),
                            child: Container(
                              width: 32,
                              height: 32,
                              decoration: BoxDecoration(
                                color: Colors.black.withValues(alpha: 0.38),
                                shape: BoxShape.circle,
                                border: Border.all(color: Colors.white.withValues(alpha: 0.2)),
                              ),
                              child: const Icon(
                                Icons.chevron_left_rounded,
                                color: Colors.white,
                                size: 22,
                              ),
                            ),
                          ),
                        ),
                      ),
                      Positioned(
                        right: 14,
                        top: 0,
                        bottom: 0,
                        child: Center(
                          child: GestureDetector(
                            onTap: () => ctrl.nextImage(gallery.length),
                            child: Container(
                              width: 32,
                              height: 32,
                              decoration: BoxDecoration(
                                color: Colors.black.withValues(alpha: 0.38),
                                shape: BoxShape.circle,
                                border: Border.all(color: Colors.white.withValues(alpha: 0.2)),
                              ),
                              child: const Icon(
                                Icons.chevron_right_rounded,
                                color: Colors.white,
                                size: 22,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],

                    if (gallery.length > 1)
                      Positioned(
                        bottom: 16,
                        right: 20,
                        child: Obx(() {
                          final currentIdx = ctrl.activeImageIndex.value;
                          return Container(
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                            decoration: BoxDecoration(
                              color: Colors.black.withValues(alpha: 0.65),
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(color: Colors.white.withValues(alpha: 0.15)),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Row(
                                  children: List.generate(gallery.length, (idx) {
                                    final isCurrent = currentIdx == idx;
                                    return AnimatedContainer(
                                      duration: const Duration(milliseconds: 250),
                                      margin: const EdgeInsets.symmetric(horizontal: 2.5),
                                      width: isCurrent ? 16 : 5,
                                      height: 5,
                                      decoration: BoxDecoration(
                                        color: isCurrent
                                            ? Colors.white
                                            : Colors.white.withValues(alpha: 0.4),
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                    );
                                  }),
                                ),
                                const SizedBox(width: 8),
                                Text(
                                  '${currentIdx + 1}/${gallery.length}',
                                  style: const TextStyle(
                                    fontSize: 10.5,
                                    fontWeight: FontWeight.w700,
                                    color: Colors.white,
                                  ),
                                ),
                              ],
                            ),
                          );
                        }),
                      ),

                    Positioned(
                      bottom: 16,
                      left: 20,
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                        decoration: BoxDecoration(
                          color: Colors.black.withValues(alpha: 0.7),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(color: Colors.white.withValues(alpha: 0.2)),
                        ),
                        child: Row(
                          children: [
                            const Icon(Icons.star_rounded, size: 16, color: AppColor.star),
                            const SizedBox(width: 4),
                            Text(
                              '$spotRating',
                              style: const TextStyle(
                                fontSize: 12.5,
                                fontWeight: FontWeight.w800,
                                color: Colors.white,
                              ),
                            ),
                            const SizedBox(width: 6),
                            Text(
                              '($reviewsCount ulasan)',
                              style: const TextStyle(
                                fontSize: 11,
                                color: AppColor.border,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4.5),
                      decoration: BoxDecoration(
                        color: AppColor.surfaceLight,
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: AppColor.border),
                      ),
                      child: Text(
                        spotCategory.toUpperCase(),
                        style: const TextStyle(
                          fontSize: 10.5,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 0.6,
                          color: AppColor.primary,
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),

                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            spotName,
                            style: const TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.w800,
                              letterSpacing: -0.5,
                              color: AppColor.textPrimary,
                            ),
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                          decoration: BoxDecoration(
                            color: AppColor.surfaceLight,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: AppColor.border),
                          ),
                          child: const Row(
                            children: [
                              Icon(Icons.verified_rounded, size: 14, color: AppColor.primary),
                              SizedBox(width: 4),
                              Text(
                                'Verified',
                                style: TextStyle(
                                  fontSize: 10.5,
                                  fontWeight: FontWeight.w800,
                                  color: AppColor.primary,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),

                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Icon(Icons.location_on_rounded, size: 16, color: AppColor.textSecondary),
                        const SizedBox(width: 6),
                        Expanded(
                          child: Text(
                            spotAddress,
                            style: const TextStyle(
                              fontSize: 13,
                              color: AppColor.textDark,
                              height: 1.35,
                            ),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 18),

                    Row(
                      children: [
                        Expanded(
                          child: Container(
                            padding: const EdgeInsets.all(14),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(16),
                              border: Border.all(color: AppColor.border),
                              boxShadow: [
                                BoxShadow(
                                  color: AppColor.textPrimary.withValues(alpha: 0.05),
                                  blurRadius: 10,
                                  offset: const Offset(0, 3),
                                ),
                              ],
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: const [
                                    Icon(Icons.access_time_rounded, size: 15, color: AppColor.primary),
                                    SizedBox(width: 6),
                                    Text(
                                      'Jam Buka',
                                      style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: AppColor.textSecondary),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  openHours,
                                  style: const TextStyle(
                                    fontSize: 12.5,
                                    fontWeight: FontWeight.w800,
                                    color: AppColor.textPrimary,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Container(
                            padding: const EdgeInsets.all(14),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(16),
                              border: Border.all(color: AppColor.border),
                              boxShadow: [
                                BoxShadow(
                                  color: AppColor.textPrimary.withValues(alpha: 0.05),
                                  blurRadius: 10,
                                  offset: const Offset(0, 3),
                                ),
                              ],
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: const [
                                    Icon(Icons.payments_outlined, size: 15, color: AppColor.primary),
                                    SizedBox(width: 6),
                                    Text(
                                      'Kisaran Harga',
                                      style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: AppColor.textSecondary),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  priceRange,
                                  style: const TextStyle(
                                    fontSize: 12.5,
                                    fontWeight: FontWeight.w800,
                                    color: AppColor.textPrimary,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 22),

                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                      decoration: BoxDecoration(
                        color: AppColor.surface,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: AppColor.border),
                      ),
                      child: Row(
                        children: [
                          const Icon(Icons.bolt_rounded, color: AppColor.primary, size: 18),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              highlight,
                              style: const TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w700,
                                color: AppColor.textBody,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 16),

                    const Text(
                      'Tentang Tempat',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w800,
                        color: AppColor.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      description,
                      style: const TextStyle(
                        fontSize: 13,
                        height: 1.55,
                        color: AppColor.textDark,
                      ),
                    ),

                    const SizedBox(height: 22),

                    const Text(
                      'Fasilitas Lengkap',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w800,
                        color: AppColor.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: facilities.map((fac) {
                        return Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: AppColor.border),
                            boxShadow: [
                              BoxShadow(
                                color: AppColor.textPrimary.withValues(alpha: 0.03),
                                blurRadius: 6,
                                offset: const Offset(0, 2),
                              ),
                            ],
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Icon(Icons.check_circle_outline_rounded, size: 14, color: AppColor.primary),
                              const SizedBox(width: 6),
                              Text(
                                fac.toString(),
                                style: const TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                  color: AppColor.textBody,
                                ),
                              ),
                            ],
                          ),
                        );
                      }).toList(),
                    ),

                    if (signatureMenu.isNotEmpty) ...[
                      const SizedBox(height: 24),
                      const Text(
                        'Menu Andalan',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w800,
                          color: AppColor.textPrimary,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Column(
                        children: signatureMenu.map((item) {
                          return Container(
                            margin: const EdgeInsets.only(bottom: 8),
                            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(14),
                              border: Border.all(color: AppColor.surfaceLight),
                              boxShadow: [
                                BoxShadow(
                                  color: AppColor.textPrimary.withValues(alpha: 0.03),
                                  blurRadius: 8,
                                  offset: const Offset(0, 2),
                                ),
                              ],
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Row(
                                  children: [
                                    Container(
                                      padding: const EdgeInsets.all(7),
                                      decoration: BoxDecoration(
                                        color: AppColor.surfaceGreen,
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                      child: const Icon(Icons.local_cafe_outlined, size: 16, color: AppColor.primary),
                                    ),
                                    const SizedBox(width: 10),
                                    Text(
                                      item['name'] as String,
                                      style: const TextStyle(
                                        fontSize: 13,
                                        fontWeight: FontWeight.w700,
                                        color: AppColor.textHeading,
                                      ),
                                    ),
                                  ],
                                ),
                                Text(
                                  item['price'] as String,
                                  style: const TextStyle(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w800,
                                    color: AppColor.primary,
                                  ),
                                ),
                              ],
                            ),
                          );
                        }).toList(),
                      ),
                    ],

                    const SizedBox(height: 26),

                    Container(
                      padding: const EdgeInsets.all(18),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(22),
                        border: Border.all(color: AppColor.border),
                        boxShadow: [
                          BoxShadow(
                            color: AppColor.textPrimary.withValues(alpha: 0.06),
                            blurRadius: 14,
                            offset: const Offset(0, 4),
                            spreadRadius: 0,
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.all(9),
                                decoration: BoxDecoration(
                                  color: AppColor.surfaceGreen,
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: const Icon(
                                  Icons.map_rounded,
                                  color: AppColor.primary,
                                  size: 20,
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Text(
                                      'Lokasi & Peta',
                                      style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w800,
                                        color: AppColor.textPrimary,
                                      ),
                                    ),
                                    const SizedBox(height: 2),
                                    Text(
                                      '${ctrl.spotLatLng.latitude.toStringAsFixed(5)}, ${ctrl.spotLatLng.longitude.toStringAsFixed(5)}',
                                      style: const TextStyle(
                                        fontSize: 11.5,
                                        color: AppColor.textSecondary,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              GestureDetector(
                                onTap: () {
                                  if (ctrl.showRouteOverlay.value) {
                                    ctrl.focusOnSpot();
                                  } else {
                                    ctrl.fitRouteBounds();
                                  }
                                },
                                child: Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                                  decoration: BoxDecoration(
                                    color: ctrl.showRouteOverlay.value
                                        ? AppColor.primary
                                        : AppColor.surfaceGreen,
                                    borderRadius: BorderRadius.circular(10),
                                    border: Border.all(
                                      color: AppColor.primary.withValues(alpha: 0.35),
                                    ),
                                  ),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Icon(
                                        ctrl.showRouteOverlay.value
                                            ? Icons.place_rounded
                                            : Icons.route_rounded,
                                        size: 14,
                                        color: ctrl.showRouteOverlay.value
                                            ? Colors.white
                                            : AppColor.primary,
                                      ),
                                      const SizedBox(width: 4),
                                      Text(
                                        ctrl.showRouteOverlay.value ? 'Fokus Spot' : 'Lihat Rute',
                                        style: TextStyle(
                                          fontSize: 11,
                                          fontWeight: FontWeight.w700,
                                          color: ctrl.showRouteOverlay.value
                                              ? Colors.white
                                              : AppColor.primary,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 14),
                          ClipRRect(
                            borderRadius: BorderRadius.circular(16),
                            child: SizedBox(
                              height: 220,
                              width: double.infinity,
                              child: Stack(
                                children: [
                                  FlutterMap(
                                    mapController: ctrl.mapController,
                                    options: MapOptions(
                                      initialCenter: ctrl.spotLatLng,
                                      initialZoom: 15.5,
                                      minZoom: 10,
                                      maxZoom: 18,
                                    ),
                                    children: [
                                      TileLayer(
                                        urlTemplate:
                                            'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                                        userAgentPackageName: 'com.pnongki.app',
                                      ),
                                      if (ctrl.showRouteOverlay.value)
                                        PolylineLayer(
                                          polylines: [
                                            Polyline(
                                              points: [
                                                ctrl.departureLatLng,
                                                ctrl.spotLatLng,
                                              ],
                                              strokeWidth: 4,
                                              color: AppColor.primary,
                                            ),
                                          ],
                                        ),
                                      MarkerLayer(
                                        markers: [
                                          if (ctrl.showRouteOverlay.value)
                                            Marker(
                                              point: ctrl.departureLatLng,
                                              width: 42,
                                              height: 42,
                                              child: Container(
                                                decoration: BoxDecoration(
                                                  color: AppColor.secondary,
                                                  shape: BoxShape.circle,
                                                  border: Border.all(
                                                    color: Colors.white,
                                                    width: 2.5,
                                                  ),
                                                  boxShadow: [
                                                    BoxShadow(
                                                      color: AppColor.shadow
                                                          .withValues(alpha: 0.25),
                                                      blurRadius: 8,
                                                      offset: const Offset(0, 2),
                                                    ),
                                                  ],
                                                ),
                                                child: const Icon(
                                                  Icons.my_location_rounded,
                                                  color: Colors.white,
                                                  size: 18,
                                                ),
                                              ),
                                            ),
                                          Marker(
                                            point: ctrl.spotLatLng,
                                            width: 150,
                                            height: 68,
                                            child: Column(
                                              mainAxisSize: MainAxisSize.min,
                                              children: [
                                                Container(
                                                  padding: const EdgeInsets.symmetric(
                                                      horizontal: 8, vertical: 3),
                                                  decoration: BoxDecoration(
                                                    color: AppColor.primary,
                                                    borderRadius: BorderRadius.circular(8),
                                                    boxShadow: [
                                                      BoxShadow(
                                                        color: AppColor.shadow
                                                            .withValues(alpha: 0.2),
                                                        blurRadius: 6,
                                                        offset: const Offset(0, 2),
                                                      ),
                                                    ],
                                                  ),
                                                  child: Text(
                                                    spotName,
                                                    maxLines: 1,
                                                    overflow: TextOverflow.ellipsis,
                                                    style: const TextStyle(
                                                      fontSize: 10.5,
                                                      fontWeight: FontWeight.w800,
                                                      color: Colors.white,
                                                    ),
                                                  ),
                                                ),
                                                const SizedBox(height: 2),
                                                Container(
                                                  padding: const EdgeInsets.all(5),
                                                  decoration: BoxDecoration(
                                                    color: Colors.white,
                                                    shape: BoxShape.circle,
                                                    border: Border.all(
                                                      color: AppColor.primary,
                                                      width: 2.5,
                                                    ),
                                                    boxShadow: [
                                                      BoxShadow(
                                                        color: AppColor.shadow
                                                            .withValues(alpha: 0.25),
                                                        blurRadius: 8,
                                                        offset: const Offset(0, 2),
                                                      ),
                                                    ],
                                                  ),
                                                  child: const Icon(
                                                    Icons.local_cafe_rounded,
                                                    size: 14,
                                                    color: AppColor.primary,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                  Positioned(
                                    right: 10,
                                    bottom: 10,
                                    child: Column(
                                      children: [
                                        GestureDetector(
                                          onTap: ctrl.zoomIn,
                                          child: Container(
                                            width: 34,
                                            height: 34,
                                            decoration: BoxDecoration(
                                              color: Colors.white,
                                              borderRadius: BorderRadius.circular(10),
                                              border: Border.all(color: AppColor.border),
                                              boxShadow: [
                                                BoxShadow(
                                                  color: AppColor.shadow
                                                      .withValues(alpha: 0.12),
                                                  blurRadius: 6,
                                                  offset: const Offset(0, 2),
                                                ),
                                              ],
                                            ),
                                            child: const Icon(
                                              Icons.add_rounded,
                                              size: 18,
                                              color: AppColor.textPrimary,
                                            ),
                                          ),
                                        ),
                                        const SizedBox(height: 6),
                                        GestureDetector(
                                          onTap: ctrl.zoomOut,
                                          child: Container(
                                            width: 34,
                                            height: 34,
                                            decoration: BoxDecoration(
                                              color: Colors.white,
                                              borderRadius: BorderRadius.circular(10),
                                              border: Border.all(color: AppColor.border),
                                              boxShadow: [
                                                BoxShadow(
                                                  color: AppColor.shadow
                                                      .withValues(alpha: 0.12),
                                                  blurRadius: 6,
                                                  offset: const Offset(0, 2),
                                                ),
                                              ],
                                            ),
                                            child: const Icon(
                                              Icons.remove_rounded,
                                              size: 18,
                                              color: AppColor.textPrimary,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  Positioned(
                                    left: 8,
                                    bottom: 8,
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 7, vertical: 3),
                                      decoration: BoxDecoration(
                                        color: Colors.white.withValues(alpha: 0.88),
                                        borderRadius: BorderRadius.circular(6),
                                      ),
                                      child: const Text(
                                        '© OpenStreetMap',
                                        style: TextStyle(
                                          fontSize: 9.5,
                                          fontWeight: FontWeight.w600,
                                          color: AppColor.textSecondary,
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          const SizedBox(height: 10),
                          Row(
                            children: [
                              const Icon(
                                Icons.location_on_outlined,
                                size: 15,
                                color: AppColor.primary,
                              ),
                              const SizedBox(width: 6),
                              Expanded(
                                child: Text(
                                  spotAddress,
                                  style: const TextStyle(
                                    fontSize: 12,
                                    color: AppColor.textSecondary,
                                    height: 1.35,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 24),

                    Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(22),
                        border: Border.all(color: AppColor.primary.withValues(alpha: 0.35), width: 1.5),
                        boxShadow: [
                          BoxShadow(
                            color: AppColor.textPrimary.withValues(alpha: 0.06),
                            blurRadius: 14,
                            offset: const Offset(0, 4),
                            spreadRadius: 0,
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.all(9),
                                decoration: BoxDecoration(
                                  color: AppColor.primary,
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: const Icon(
                                  Icons.directions_bus_rounded,
                                  color: Colors.white,
                                  size: 20,
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: const [
                                    Text(
                                      'Rute Transportasi Umum',
                                      style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w800,
                                        color: AppColor.textPrimary,
                                      ),
                                    ),
                                    SizedBox(height: 2),
                                    Text(
                                      'Panduan angkot & bus umum ke sini',
                                      style: TextStyle(fontSize: 11.5, color: AppColor.textSecondary),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 18),

                          const Text(
                            'Pilih Titik Keberangkatan:',
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                              color: AppColor.textDark,
                            ),
                          ),
                          const SizedBox(height: 8),
                          GestureDetector(
                            onTap: () => _showPilihTitikKeberangkatanModal(context, ctrl),
                            child: Container(
                              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                              decoration: BoxDecoration(
                                color: AppColor.surface,
                                borderRadius: BorderRadius.circular(14),
                                border: Border.all(color: AppColor.border),
                              ),
                              child: Row(
                                children: [
                                  const Icon(Icons.my_location_rounded, size: 18, color: AppColor.primary),
                                  const SizedBox(width: 10),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          ctrl.departurePoints.isEmpty
                                              ? 'Memuat titik keberangkatan...'
                                              : ctrl.departurePoints[ctrl.selectedDepartureIndex.value.clamp(0, ctrl.departurePoints.length - 1)]['name'] as String,
                                          style: const TextStyle(
                                            fontSize: 13.5,
                                            fontWeight: FontWeight.w800,
                                            color: AppColor.textPrimary,
                                          ),
                                        ),
                                        const SizedBox(height: 1),
                                        Text(
                                          ctrl.departurePoints.isEmpty
                                              ? 'Zona: Bandung'
                                              : 'Zona: ${ctrl.departurePoints[ctrl.selectedDepartureIndex.value.clamp(0, ctrl.departurePoints.length - 1)]['zone']}',
                                          style: const TextStyle(
                                            fontSize: 11,
                                            color: AppColor.textSecondary,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                    decoration: BoxDecoration(
                                      color: AppColor.primary.withValues(alpha: 0.12),
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    child: const Row(
                                      children: [
                                        Text(
                                          'Ganti',
                                          style: TextStyle(
                                            fontSize: 11,
                                            fontWeight: FontWeight.w700,
                                            color: AppColor.primary,
                                          ),
                                        ),
                                        Icon(Icons.keyboard_arrow_down_rounded, size: 16, color: AppColor.primary),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),

                          const SizedBox(height: 16),

                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                            decoration: BoxDecoration(
                              color: AppColor.surface,
                              borderRadius: BorderRadius.circular(14),
                              border: Border.all(color: AppColor.border),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceAround,
                              children: [
                                Column(
                                  children: [
                                    const Text('Waktu Tempuh', style: TextStyle(fontSize: 10.5, color: AppColor.textSecondary)),
                                    const SizedBox(height: 3),
                                    Text(
                                      rute['totalTime'] as String,
                                      style: const TextStyle(
                                        fontSize: 13,
                                        fontWeight: FontWeight.w800,
                                        color: AppColor.primary,
                                      ),
                                    ),
                                  ],
                                ),
                                Container(height: 26, width: 1, color: AppColor.borderLight),
                                Column(
                                  children: [
                                    const Text('Total Tarif', style: TextStyle(fontSize: 10.5, color: AppColor.textSecondary)),
                                    const SizedBox(height: 3),
                                    Text(
                                      rute['totalCost'] as String,
                                      style: const TextStyle(
                                        fontSize: 13,
                                        fontWeight: FontWeight.w800,
                                        color: AppColor.primary,
                                      ),
                                    ),
                                  ],
                                ),
                                Container(height: 26, width: 1, color: AppColor.borderLight),
                                Column(
                                  children: [
                                    const Text('Perkiraan Jarak', style: TextStyle(fontSize: 10.5, color: AppColor.textSecondary)),
                                    const SizedBox(height: 3),
                                    Text(
                                      rute['distance'] as String,
                                      style: const TextStyle(
                                        fontSize: 13,
                                        fontWeight: FontWeight.w800,
                                        color: AppColor.textPrimary,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),

                          const SizedBox(height: 18),

                          const Text(
                            'Tahapan Rute Perjalanan:',
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w800,
                              color: AppColor.textPrimary,
                            ),
                          ),
                          const SizedBox(height: 12),

                          ListView.builder(
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            itemCount: (rute['steps'] as List).length,
                            itemBuilder: (context, stepIndex) {
                              final step = (rute['steps'] as List)[stepIndex] as Map<String, dynamic>;
                              final isLast = stepIndex == (rute['steps'] as List).length - 1;

                              IconData stepIcon;
                              Color iconColor = AppColor.primary;

                              if (step['type'] == 'walk') {
                                stepIcon = Icons.directions_walk_rounded;
                                iconColor = AppColor.textSecondary;
                              } else if (step['type'] == 'bus') {
                                stepIcon = Icons.directions_bus_rounded;
                                iconColor = AppColor.primary;
                              } else if (step['type'] == 'angkot') {
                                stepIcon = Icons.airport_shuttle_rounded;
                                iconColor = AppColor.warningDark;
                              } else {
                                stepIcon = Icons.storefront_rounded;
                                iconColor = AppColor.textPrimary;
                              }

                              return IntrinsicHeight(
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Column(
                                      children: [
                                        Container(
                                          width: 30,
                                          height: 30,
                                          decoration: BoxDecoration(
                                            color: iconColor.withValues(alpha: 0.12),
                                            shape: BoxShape.circle,
                                            border: Border.all(color: iconColor, width: 1.5),
                                          ),
                                          child: Center(
                                            child: Icon(stepIcon, size: 16, color: iconColor),
                                          ),
                                        ),
                                        if (!isLast)
                                          Expanded(
                                            child: Container(
                                              width: 2,
                                              color: AppColor.borderLight,
                                              margin: const EdgeInsets.symmetric(vertical: 4),
                                            ),
                                          ),
                                      ],
                                    ),
                                    const SizedBox(width: 12),

                                    Expanded(
                                      child: Padding(
                                        padding: EdgeInsets.only(bottom: isLast ? 0 : 18),
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Row(
                                              children: [
                                                Container(
                                                  padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2.5),
                                                  decoration: BoxDecoration(
                                                    color: (step['badgeColor'] as Color).withValues(alpha: 0.12),
                                                    borderRadius: BorderRadius.circular(6),
                                                  ),
                                                  child: Text(
                                                    step['badge'] as String,
                                                    style: TextStyle(
                                                      fontSize: 10,
                                                      fontWeight: FontWeight.w800,
                                                      color: step['badgeColor'] as Color,
                                                    ),
                                                  ),
                                                ),
                                                const Spacer(),
                                                Text(
                                                  step['time'] as String,
                                                  style: const TextStyle(
                                                    fontSize: 11,
                                                    fontWeight: FontWeight.w600,
                                                    color: AppColor.textMuted,
                                                  ),
                                                ),
                                              ],
                                            ),
                                            const SizedBox(height: 5),
                                            Text(
                                              step['title'] as String,
                                              style: const TextStyle(
                                                fontSize: 13,
                                                fontWeight: FontWeight.w800,
                                                color: AppColor.textHeading,
                                              ),
                                            ),
                                            const SizedBox(height: 2),
                                            Text(
                                              step['desc'] as String,
                                              style: const TextStyle(
                                                fontSize: 12,
                                                height: 1.35,
                                                color: AppColor.textSecondary,
                                              ),
                                            ),
                                            if (step.containsKey('fare')) ...[
                                              const SizedBox(height: 4),
                                              Text(
                                                'Tarif: ${step['fare']}',
                                                style: const TextStyle(
                                                  fontSize: 11.5,
                                                  fontWeight: FontWeight.w700,
                                                  color: AppColor.primary,
                                                ),
                                              ),
                                            ],
                                          ],
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              );
                            },
                          ),

                          const SizedBox(height: 14),

                          GestureDetector(
                            onTap: () {
                              ctrl.fitRouteBounds();
                              final depName = ctrl.departurePoints.isEmpty
                                  ? 'Bandung'
                                  : ctrl.departurePoints[ctrl.selectedDepartureIndex.value.clamp(0, ctrl.departurePoints.length - 1)]['name'];
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text('Rute $spotName dari $depName ditampilkan di peta!'),
                                  backgroundColor: AppColor.primary,
                                  duration: const Duration(seconds: 2),
                                ),
                              );
                            },
                            child: Container(
                              width: double.infinity,
                              padding: const EdgeInsets.symmetric(vertical: 12),
                              decoration: BoxDecoration(
                                color: AppColor.primary,
                                borderRadius: BorderRadius.circular(14),
                                boxShadow: [
                                  BoxShadow(
                                    color: AppColor.textPrimary.withValues(alpha: 0.1),
                                    blurRadius: 8,
                                    offset: const Offset(0, 2),
                                  ),
                                ],
                              ),
                              child: const Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(Icons.navigation_rounded, size: 16, color: Colors.white),
                                  SizedBox(width: 8),
                                  Text(
                                    'Buka Navigasi Rute Langsung',
                                    style: TextStyle(
                                      fontSize: 13,
                                      fontWeight: FontWeight.w800,
                                      color: Colors.white,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 35),
                  ],
                ),
              ),
            ),
          ],
        ),
        );
      }),
    );
  }
}
