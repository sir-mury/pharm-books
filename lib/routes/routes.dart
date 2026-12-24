import 'package:get_x_master/get_x_master.dart';
import 'package:pharm_books/pages/dashboard.dart';
import 'package:pharm_books/pages/homepage.dart';

class Routes {
  static const String shell = '/';
  static const String login = '/login';
  static const String dashboard = '/dashboard';
  static const String homepage = '/homepage';

  List<GetPage> pages = [
    GetPage(
      name: shell,
      page: () => const Homepage(),
      children: [GetPage(name: dashboard, page: () => const Dashboard())],
    ),
  ];
}
