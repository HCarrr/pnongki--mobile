import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:pnongki/utilities/color.dart';

class ApiService {
  static const String baseUrl = 'https://pnongki-backend.vercel.app/api';
  static String? authToken;

  static Map<String, String> _headers() {
    final headers = <String, String>{
      'Content-Type': 'application/json',
      'Accept': 'application/json',
    };
    if (authToken != null && authToken!.isNotEmpty) {
      headers['Authorization'] = 'Bearer $authToken';
    }
    return headers;
  }

  static dynamic _handleResponse(http.Response response) {
    final body = response.body.trim();
    dynamic decoded;
    if (body.isNotEmpty) {
      try {
        decoded = jsonDecode(body);
      } catch (_) {
        decoded = body;
      }
    }

    if (response.statusCode >= 200 && response.statusCode < 300) {
      return decoded;
    }

    String message = 'Request gagal (${response.statusCode})';
    if (decoded is Map && decoded['message'] != null) {
      final rawMsg = decoded['message'];
      if (rawMsg is List) {
        message = rawMsg.join(', ');
      } else {
        message = rawMsg.toString();
      }
    }
    throw Exception(message);
  }

  static Future<dynamic> get(String path) async {
    final response = await http
        .get(Uri.parse('$baseUrl$path'), headers: _headers())
        .timeout(const Duration(seconds: 15));
    return _handleResponse(response);
  }

  static Future<dynamic> post(String path, Map<String, dynamic> body) async {
    final response = await http
        .post(
          Uri.parse('$baseUrl$path'),
          headers: _headers(),
          body: jsonEncode(body),
        )
        .timeout(const Duration(seconds: 15));
    return _handleResponse(response);
  }

  static Future<dynamic> patch(String path, Map<String, dynamic> body) async {
    final response = await http
        .patch(
          Uri.parse('$baseUrl$path'),
          headers: _headers(),
          body: jsonEncode(body),
        )
        .timeout(const Duration(seconds: 15));
    return _handleResponse(response);
  }

  static Future<dynamic> delete(String path) async {
    final response = await http
        .delete(Uri.parse('$baseUrl$path'), headers: _headers())
        .timeout(const Duration(seconds: 15));
    return _handleResponse(response);
  }

  static String formatTimeAgo(String? isoDate) {
    if (isoDate == null || isoDate.isEmpty) return 'Baru saja';
    final parsed = DateTime.tryParse(isoDate);
    if (parsed == null) return 'Baru saja';

    final diff = DateTime.now().difference(parsed.toLocal());
    if (diff.inSeconds < 60) return 'Baru saja';
    if (diff.inMinutes < 60) return '${diff.inMinutes} menit lalu';
    if (diff.inHours < 24) return '${diff.inHours} jam lalu';
    if (diff.inDays == 1) return 'Kemarin';
    if (diff.inDays < 7) return '${diff.inDays} hari lalu';
    if (diff.inDays < 30) return '${(diff.inDays / 7).floor()} minggu lalu';

    final local = parsed.toLocal();
    return '${local.day.toString().padLeft(2, '0')}/${local.month.toString().padLeft(2, '0')}/${local.year}';
  }

  static Color parseHexColor(String hex, [Color fallback = AppColor.primary]) {
    final cleaned = hex.replaceAll('#', '').trim();
    if (cleaned.length == 6) {
      final value = int.tryParse('FF$cleaned', radix: 16);
      if (value != null) return Color(value);
    } else if (cleaned.length == 8) {
      final value = int.tryParse(cleaned, radix: 16);
      if (value != null) return Color(value);
    }
    return fallback;
  }

  static IconData mapIconName(String? iconName) {
    switch ((iconName ?? '').toLowerCase().trim()) {
      case 'discount':
      case 'discount_rounded':
        return Icons.discount_rounded;
      case 'music_note':
      case 'music_note_rounded':
        return Icons.music_note_rounded;
      case 'storefront':
      case 'storefront_rounded':
        return Icons.storefront_rounded;
      case 'coffee':
      case 'coffee_rounded':
        return Icons.coffee_rounded;
      case 'local_offer':
      case 'local_offer_rounded':
        return Icons.local_offer_rounded;
      case 'chat':
      case 'chat_bubble':
      case 'chat_bubble_outline':
        return Icons.chat_bubble_outline_rounded;
      case 'celebration':
      case 'celebration_rounded':
        return Icons.celebration_rounded;
      case 'school':
      case 'school_rounded':
        return Icons.school_rounded;
      case 'train':
      case 'train_rounded':
        return Icons.train_rounded;
      case 'directions_transit':
      case 'directions_transit_rounded':
        return Icons.directions_transit_rounded;
      case 'directions_bus':
      case 'directions_bus_rounded':
        return Icons.directions_bus_rounded;
      case 'account_balance':
      case 'account_balance_rounded':
        return Icons.account_balance_rounded;
      case 'traffic':
      case 'traffic_rounded':
        return Icons.traffic_rounded;
      case 'star':
      case 'star_rounded':
        return Icons.star_rounded;
      case 'groups':
      case 'groups_rounded':
        return Icons.groups_rounded;
      case 'notifications':
      case 'notifications_rounded':
        return Icons.notifications_rounded;
      default:
        return Icons.local_cafe_rounded;
    }
  }
}
