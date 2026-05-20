import 'package:get/get.dart';
import 'package:latres/routes/app_routes.dart';
import 'package:latres/view/login_view.dart';
import 'package:latres/controller/login_controller.dart';
import 'package:latres/view/bottom_nav.dart';
import 'package:latres/controller/main_controller.dart';
import 'package:latres/view/detail_view.dart';
import 'package:latres/controller/detail_controller.dart';

class AppPages {
  static final pages = [
    GetPage(
      name: Routes.LOGIN,
      page: () => const LoginView(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => LoginController());
      }),
    ),
    GetPage(
      name: Routes.MAIN,
      page: () => const MainView(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => MainController());
      }),
    ),
    GetPage(
      name: Routes.DETAIL,
      page: () => const DetailView(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => DetailController());
      }),
    ),
  ];
}
