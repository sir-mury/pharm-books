// main entry point of the application
import 'package:get_x_master/get_x_master.dart';
import 'package:pharm_books/controllers/auth_controller.dart';
import 'package:pharm_books/controllers/navigation_controller.dart';

class App extends GetView<NavigationController> {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    AuthController authController = Get.smartFind<AuthController>();
    return Obx(() {
      return authController.isLoggedIn.value
          ? controller.currentPage.value
          : controller.currentPage.value;
    });
  }
}
