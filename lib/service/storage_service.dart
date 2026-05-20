import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:hive_flutter/hive_flutter.dart';

class StorageService extends GetxService {
  late SharedPreferences _prefs;
  late Box _favoritesBox;

  Future<StorageService> init() async {
    _prefs = await SharedPreferences.getInstance();

    await Hive.initFlutter();
    _favoritesBox = await Hive.openBox('favorites');

    return this;
  }

  //SharedPreferences
  Future<void> saveLoginInfo(String username) async {
    await _prefs.setString('username', username);
    await _prefs.setBool('isLoggedIn', true);
  }

  Future<void> clearLoginInfo() async {
    await _prefs.remove('username');
    await _prefs.remove('isLoggedIn');
  }

  bool get isLoggedIn => _prefs.getBool('isLoggedIn') ?? false;
  String get username => _prefs.getString('username') ?? 'Guest';

  //Hive/Favorite
  Box get favoritesBox => _favoritesBox;

  Future<void> addFavorite(Map<String, dynamic> show) async {
    await _favoritesBox.put(show['id'], show);
  }

  Future<void> removeFavorite(int id) async {
    await _favoritesBox.delete(id);
  }

  bool isFavorite(int id) {
    return _favoritesBox.containsKey(id);
  }

  List<Map<String, dynamic>> getFavorites() {
    return _favoritesBox.values
        .map((e) => Map<String, dynamic>.from(e))
        .toList();
  }
}
