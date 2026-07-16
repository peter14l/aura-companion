import 'package:shared_preferences/shared_preferences.dart';

class SettingsService {
  static const String _keyBaseUrl = 'aura_board_url';
  static const String _defaultBaseUrl = 'http://192.168.1.42:8080';

  Future<String> getBaseUrl() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_keyBaseUrl) ?? _defaultBaseUrl;
  }

  Future<void> setBaseUrl(String url) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_keyBaseUrl, url);
  }
}
