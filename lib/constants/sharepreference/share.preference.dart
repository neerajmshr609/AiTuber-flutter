import 'dart:convert';

import 'package:models/models.dart';
import 'package:shared_preferences/shared_preferences.dart';

class MySharedPreferences {
  static Future<String> getToken() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    var tokenData = prefs.getString(keyToken);
    return tokenData ?? "";
  }

  static Future<bool> save<T>(String key, T value) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    if (value is String) {
      return prefs.setString(key, value);
    }
    if (value is int) {
      return prefs.setInt(key, value);
    }
    if (value is double) {
      return prefs.setDouble(key, value);
    }
    if (value is bool) {
      return prefs.setBool(key, value);
    }
    return prefs.setString(key, value.toString());
  }

  static clearToken() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    prefs.remove(keyToken);
  }

  static clear() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    prefs.clear();
  }

  static Future<T?> getValue<T>(String keyPaymentMethod) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    var value = prefs.get(keyPaymentMethod);
    if (value is T) {
      return value;
    }
    return null;
  }

  static saveCacheRegister(CacheRegisterModel cacheRegisterModel) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    prefs.setString(keyCacheRegister, json.encode(cacheRegisterModel.toJson()));
  }

  static Future<CacheRegisterModel?> getCacheRegister() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    var data = prefs.getString(keyCacheRegister);
    if (data != null && data != "") {
      return CacheRegisterModel.fromJson(json.decode(data));
    } else {
      return null;
    }
  }

  static cleanCacheRegister() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    prefs.setString(keyCacheRegister, "");
  }
}
