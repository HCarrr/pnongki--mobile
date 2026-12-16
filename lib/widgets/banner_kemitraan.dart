import 'package:flutter/material.dart';
import 'package:pnongki/utilities/color.dart';
import 'package:pnongki/widgets/tambah_tempat_sheet.dart';

class BannerKemitraan extends StatelessWidget {
  const BannerKemitraan({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Container(
        padding: const EdgeInsets.all(22),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFF262925),
              Color(0xFF20231F),
              Color(0xFF181A17),
            ],
          ),
          borderRadius: BorderRadius.circular(24),
          border: Border.all(
            color: const Color(0xFF384333).withValues(alpha: 0.7),
            width: 1,
          ),
          boxShadow: [
            BoxShadow(
              color: AppColor.shadow.withValues(alpha: 0.16),
              blurRadius: 22,
              offset: const Offset(0, 8),
              spreadRadius: 0,
            ),
          ],
        ),
        child: LayoutBuilder(
          builder: (context, constraints) {
            final isWide = constraints.maxWidth > 520;

            final content = Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  decoration: BoxDecoration(
                    color: const Color(0xFF2D3526),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: const Color(0xFF48553B).withValues(alpha: 0.7),
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: const [
                      Icon(
                        Icons.storefront_rounded,
                        size: 13,
                        color: AppColor.lime,
                      ),
                      SizedBox(width: 6),
                      Text(
                        'KEMITRAAN PEMILIK USAHA',
                        style: TextStyle(
                          fontSize: 9.5,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 0.6,
                          color: AppColor.lime,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 14),

                const Text(
                  'Daftarkan Tempat\nUsahamu di pNongki!\nGratis!',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w800,
                    color: Colors.white,
                    height: 1.25,
                    letterSpacing: -0.5,
                  ),
                ),
                const SizedBox(height: 10),

                const Text(
                  'Jangkau ribuan mahasiswa dan komunitas lokal yang mencari tempat nongkrong, nugas, dan beraktivitas setiap hari. Dapatkan analitik pengunjung dan ulasan otentik.',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w400,
                    color: AppColor.borderLight,
                    height: 1.45,
                  ),
                ),
              ],
            );

            final button = GestureDetector(
              onTap: () => TambahTempatSheet.show(context),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
                decoration: BoxDecoration(
                  color: AppColor.lime,
                  borderRadius: BorderRadius.circular(30),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.2),
                      blurRadius: 8,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: const [
                    Icon(
                      Icons.post_add_rounded,
                      size: 18,
                      color: AppColor.textPrimary,
                    ),
                    SizedBox(width: 8),
                    Text(
                      'Tambah Tempat Sekarang',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w800,
                        color: AppColor.textPrimary,
                      ),
                    ),
                  ],
                ),
              ),
            );

            if (isWide) {
              return Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Expanded(child: content),
                  const SizedBox(width: 20),
                  button,
                ],
              );
            } else {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  content,
                  const SizedBox(height: 18),
                  button,
                ],
              );
            }
          },
        ),
      ),
    );
  }
}
