import 'package:get_x_master/get_x_master.dart';

class AuthController extends GetXController {
  RxBool isLoggedIn = false.obs;
  RxBool isObscure = false.obs;

  void toggleObscure() {
    isObscure.value = !isObscure.value;
  }
}
