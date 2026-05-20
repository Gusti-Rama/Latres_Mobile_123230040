import 'package:get/get.dart';
import 'package:latres/service/storage_service.dart';
import 'package:latres/routes/app_routes.dart';

class FavoriteController extends GetxController {
  final StorageService storage = Get.find<StorageService>();
  
  var favorites = <Map<String, dynamic>>[].obs;

  @override
  void onInit() {
    super.onInit();
    loadFavorites();
  }

  void loadFavorites() {
    favorites.assignAll(storage.getFavorites());
  }

  void removeFavorite(int id) async {
    await storage.removeFavorite(id);
    loadFavorites();
    Get.snackbar('Berhasil', 'Hapus dari Favorite');
  }

  void goToDetail(int id) async {
    await Get.toNamed(Routes.DETAIL, arguments: id);
    loadFavorites();
  }
}
