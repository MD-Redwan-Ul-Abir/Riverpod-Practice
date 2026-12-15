import 'dart:convert';

import 'package:flutter/services.dart';

class MockNoticesData {
  MockNoticesData._();

  /// Read notice ids kept in memory so a subsequent GET /notices reflects
  /// updated read states. Persisted separately in local storage.
  static final Set<String> inMemoryReadIds = {};

  static List<Map<String, dynamic>>? _cachedNotices;

  /// Loads the 12 notices from [assets/data/notices_mock.json], cached after
  /// the first read.
  static Future<List<Map<String, dynamic>>> loadNoticesJson() async {
    if (_cachedNotices != null) return _cachedNotices!;
    final jsonString = await rootBundle.loadString(
      'assets/data/notices_mock.json',
    );
    final List<dynamic> raw = jsonDecode(jsonString) as List<dynamic>;
    _cachedNotices = raw.cast<Map<String, dynamic>>();
    return _cachedNotices!;
  }
}
