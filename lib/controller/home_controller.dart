import 'package:get/get.dart';
import 'package:latres/service/api_provider.dart';
import 'package:latres/routes/app_routes.dart';

class HomeController extends GetxController {
  final ApiProvider apiProvider = ApiProvider();
  
  var isLoading = true.obs;
  var shows = <Map<String, dynamic>>[].obs;

  @override
  void onInit() {
    super.onInit();
    fetchShows();
  }

  void fetchShows() async {
    try {
      isLoading(true);
      var fetchedShows = await apiProvider.fetchShows();
      shows.assignAll(fetchedShows);
    } catch (e) {
      Get.snackbar('Error', e.toString());
    } finally {
      isLoading(false);
    }
  }

  void goToDetail(int id) {
    Get.toNamed(Routes.DETAIL, arguments: id);
  }
}
