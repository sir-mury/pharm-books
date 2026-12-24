import 'package:get_x_master/get_x_master.dart';
import 'package:pharm_books/controllers/auth_controller.dart';
import 'package:pharm_books/controllers/navigation_controller.dart';
import 'package:pharm_books/controllers/themes_controller.dart';

class InitialBindings extends Bindings {
  @override
  void dependencies() {
    Get.put(AuthController(), permanent: true);
    Get.put(NavigationController(), permanent: true);
    Get.put(ThemesController(), permanent: true);
  }
}
