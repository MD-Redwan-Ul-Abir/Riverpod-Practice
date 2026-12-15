import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../app/config/global_vars.dart';

/// A typed wrapper around [SharedPreferences] with a few session helpers.
/// Call [init] once (e.g. in `main()`) before reading or writing.
class LocalDB {
  late SharedPreferences pref;

  static const String _authTokenKey = 'authToken';

  Future<void> init() async {
    pref = await SharedPreferences.getInstance();
    Globals.authToken = pref.getString(_authTokenKey) ?? '';
  }

  Future<void> setData(String key, dynamic value) async {
    if (value is Map<String, dynamic>) {
      await pref.setString(key, jsonEncode(value));
    } else if (value is int) {
      await pref.setInt(key, value);
    } else if (value is double) {
      await pref.setDouble(key, value);
    } else if (value is bool) {
      await pref.setBool(key, value);
    } else if (value is List<String>) {
      await pref.setStringList(key, value);
    } else if (value is String) {
      await pref.setString(key, value);
    }
  }

  dynamic getData(String key, {Type? type}) {
    if (type == Map) {
      final jsonString = pref.getString(key);
      if (jsonString == null || jsonString.isEmpty) return null;
      return jsonDecode(jsonString) as Map<String, dynamic>;
    } else if (type == List) {
      return pref.getStringList(key);
    }
    return pref.get(key);
  }

  String? getString(String key) => pref.getString(key);

  bool getBool(String key, {bool defaultValue = false}) =>
      pref.getBool(key) ?? defaultValue;

  Future<void> saveAuthToken(String token) async {
    await pref.setString(_authTokenKey, token);
    Globals.authToken = token;
  }

  Future<String?> getAuthToken() async => pref.getString(_authTokenKey);

  Future<void> remove(String key) async {
    await pref.remove(key);
  }

  Future<void> clear() async {
    await pref.clear();
    Globals.authToken = '';
  }
}

/// Provides an (uninitialized) [LocalDB]. Call `init()` before use.
final localDBProvider = Provider<LocalDB>((ref) => LocalDB());

/// Provides a [LocalDB] that has already been initialized.
final initializedLocalDBProvider = FutureProvider<LocalDB>((ref) async {
  final db = LocalDB();
  await db.init();
  return db;
});
