import 'package:get_x_master/get_x_master.dart';
import 'package:pharm_books/controllers/auth_controller.dart';
import 'package:pharm_books/controllers/navigation_controller.dart';
import 'package:pharm_books/controllers/themes_controller.dart';
import 'package:pharm_books/core/shared/themes_const.dart';
import 'package:pharm_books/pages/homepage.dart';
import 'package:pharm_books/data/database/database.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  AppDatabase();
  Get.put(ThemesController());
  Get.put(NavigationController());
  Get.put(AuthController());
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    ThemesController themesController = Get.find<ThemesController>();
    return Obx(
      () => GetMaterialApp(
        defaultTransition: Transition.fade,
        themeMode: themesController.themeMode.value,
        darkTheme: ThemesConst.darkTheme,
        theme: ThemesConst.lightTheme,
        home: const Homepage(),
        debugShowCheckedModeBanner: false,
      ),
    );
  }
}
