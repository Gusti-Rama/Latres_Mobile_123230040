import 'package:get/get.dart';
import 'package:latres/service/storage_service.dart';
import 'package:latres/routes/app_routes.dart';

class ProfileController extends GetxController {
  final StorageService _storage = Get.find<StorageService>();

  var username = ''.obs;

  @override
  void onInit() {
    super.onInit();
    username.value = _storage.username;
  }

  void logout() async {
    await _storage.clearLoginInfo();
    Get.offAllNamed(Routes.LOGIN);
  }
}
