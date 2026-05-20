import 'package:get/get.dart';
import 'package:latres/view/home_view.dart';
import 'package:latres/view/favorite_view.dart';
import 'package:latres/view/profile_view.dart';

class MainController extends GetxController {
  var currentIndex = 0.obs;

  final pages = [const HomeView(), const FavoriteView(), const ProfileView()];

  void changePage(int index) {
    currentIndex.value = index;
  }
}
