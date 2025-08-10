import 'package:flutter/material.dart';

class GlobalObjectKeyManager with WidgetsBindingObserver {
  GlobalObjectKeyManager._internal();

  static final GlobalObjectKeyManager _instance =
      GlobalObjectKeyManager._internal();

  factory GlobalObjectKeyManager() => _instance;

  final Map<String, String> _keyCache = {};

  String getKey(String key) {
    return _keyCache.putIfAbsent(key, () => key);
  }

  void didChangeMemoryPressure() {
    _keyCache.clear(); // Очистка при нехватке памяти
  }
}
