import 'package:get/get.dart';
import 'package:latres/service/api_provider.dart';
import 'package:latres/service/storage_service.dart';
import 'package:latres/controller/favorite_controller.dart';

class DetailController extends GetxController {
  final ApiProvider apiProvider = ApiProvider();
  final StorageService storage = Get.find<StorageService>();
  
  var isLoading = true.obs;
  var showDetails = <String, dynamic>{}.obs;
  var isFavorite = false.obs;
  
  late int showId;

  @override
  void onInit() {
    super.onInit();
    showId = Get.arguments as int;
    checkFavorite();
    fetchDetails();
  }

  void fetchDetails() async {
    try {
      isLoading(true);
      var details = await apiProvider.fetchShowDetails(showId);
      showDetails.value = details;
    } catch (e) {
      Get.snackbar('Error', e.toString());
    } finally {
      isLoading(false);
    }
  }

  void checkFavorite() {
    isFavorite.value = storage.isFavorite(showId);
  }

  void toggleFavorite() async {
    if (isFavorite.value) {
      await storage.removeFavorite(showId);
      isFavorite.value = false;
      Get.snackbar('Berhasil', 'Hapus dari Favorite');
    } else {
      if (showDetails.isNotEmpty) {
        await storage.addFavorite(showDetails);
        isFavorite.value = true;
        Get.snackbar('Berhasil', 'Menambahkan ke Favorite');
      }
    }
    if (Get.isRegistered<FavoriteController>()) {
      Get.find<FavoriteController>().loadFavorites();
    }
  }
}
