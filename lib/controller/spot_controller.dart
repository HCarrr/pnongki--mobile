import 'package:get/get.dart';

class SpotController extends GetxController {
  final RxList<Map<String, dynamic>> spots = <Map<String, dynamic>>[
    {
      'id': 1,
      'name': 'Kopi Tuku',
      'category': 'Coffee Shop',
      'highlight': 'Kopi susu tetangga • Area outdoor adem • Ramah nugas',
      'description':
          'Tempat ngopi santai legendaris dengan es kopi susu tetangga khasnya. Suasana hangat, barista ramah, cocok untuk meet up singkat maupun nugas santai sambil menikmati udara Bandung.',
      'location': 'Citarum, Bandung',
      'address': 'Jl. R.E. Martadinata No. 102, Citarum, Kec. Bandung Wetan',
      'rating': 4.8,
      'reviewsCount': 230,
      'priceRange': 'Rp 18.000 - Rp 38.000',
      'openHours': '07.00 - 22.00 WIB',
      'image': 'https://images.unsplash.com/photo-1501339847302-ac426a4a7cbb?w=800',
      'gallery': [
        'https://images.unsplash.com/photo-1501339847302-ac426a4a7cbb?w=800',
        'https://images.unsplash.com/photo-1495474472287-4d71bcdd2085?w=800',
        'https://images.unsplash.com/photo-1554118811-1e0d58224f24?w=800',
      ],
      'facilities': [
        'WiFi Kencang',
        'Colokan Meja',
        'Area Outdoor',
        'Area AC',
        'Musholla',
        'Parkir Motor'
      ],
      'signatureMenu': [
        {'name': 'Es Kopi Susu Tetangga', 'price': 'Rp 20.000'},
        {'name': 'Donat Kampoeng Gula', 'price': 'Rp 10.000'},
        {'name': 'Earl Grey Milk Tea', 'price': 'Rp 25.000'},
      ],
      'isFavorite': false,
    },
    {
      'id': 2,
      'name': 'Sejiwa Coffee',
      'category': 'Cafe & Workspace',
      'highlight': 'Glass house modern • Wi-Fi 150 Mbps • Specialty coffee',
      'description':
          'Kafe modern berkonsep glasshouse arsitektur minimalis dengan cahaya alami yang melimpah. Sangat ideal untuk WFC (Work From Cafe), nugas skripsi, meeting klien, serta menikmati specialty coffee berkelas.',
      'location': 'Riau, Bandung',
      'address': 'Jl. Progo No. 15, Citarum, Kec. Bandung Wetan, Bandung',
      'rating': 4.7,
      'reviewsCount': 345,
      'priceRange': 'Rp 25.000 - Rp 65.000',
      'openHours': '06.00 - 23.00 WIB',
      'image': 'https://images.unsplash.com/photo-1554118811-1e0d58224f24?w=800',
      'gallery': [
        'https://images.unsplash.com/photo-1554118811-1e0d58224f24?w=800',
        'https://images.unsplash.com/photo-1501339847302-ac426a4a7cbb?w=800',
        'https://images.unsplash.com/photo-1445116572660-236099ec97a0?w=800',
      ],
      'facilities': [
        'High Speed WiFi',
        'Stopkontak Tiap Meja',
        'Ruang AC Nyaman',
        'Meeting Pod',
        'Musholla Bersih',
        'Valet Parking'
      ],
      'signatureMenu': [
        {'name': 'Sejiwa Iced Latte', 'price': 'Rp 35.000'},
        {'name': 'Croissant Butter Almond', 'price': 'Rp 28.000'},
        {'name': 'Truffle Fries', 'price': 'Rp 38.000'},
      ],
      'isFavorite': false,
    },
    {
      'id': 3,
      'name': 'Tempat Nongki Rooftop',
      'category': 'Cafe & Hangout',
      'highlight': 'City light Bandung • Angin sejuk • Live acoustic',
      'description':
          'Spot nongkrong rooftop dengan view panorama kota Bandung yang menawan di malam hari. Cocok buat kumpul bareng teman kuliah, santai sehabis jam kelas, ditemani makanan ringan dan minuman segar.',
      'location': 'Dago Atas, Bandung',
      'address': 'Jl. Ir. H. Juanda No. 342, Dago, Coblong, Kota Bandung',
      'rating': 4.9,
      'reviewsCount': 198,
      'priceRange': 'Rp 20.000 - Rp 50.000',
      'openHours': '10.00 - 00.00 WIB',
      'image': 'https://images.unsplash.com/photo-1445116572660-236099ec97a0?w=800',
      'gallery': [
        'https://images.unsplash.com/photo-1445116572660-236099ec97a0?w=800',
        'https://images.unsplash.com/photo-1554118811-1e0d58224f24?w=800',
        'https://images.unsplash.com/photo-1501339847302-ac426a4a7cbb?w=800',
      ],
      'facilities': [
        'Rooftop View',
        'Live Music',
        'WiFi Gratis',
        'Smoking Area Luas',
        'Musholla',
        'Parkir Mobil/Motor'
      ],
      'signatureMenu': [
        {'name': 'Sunset Mocktail Fizz', 'price': 'Rp 28.000'},
        {'name': 'Pisang Bakar Keju Brown Sugar', 'price': 'Rp 22.000'},
        {'name': 'Caramel Macchiato Cold', 'price': 'Rp 32.000'},
      ],
      'isFavorite': false,
    },
  ].obs;

  void toggleFavorite(int index) {
    final spot = Map<String, dynamic>.from(spots[index]);
    spot['isFavorite'] = !(spot['isFavorite'] as bool);
    spots[index] = spot;
  }
}
