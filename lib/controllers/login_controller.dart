import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Logincontroller extends GetxController {
  RxBool isloading = false.obs;

  Future<void> submit() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    await pref.setBool('isLoggedIn', true);
    isloading.value = true;

    await Future.delayed(Duration(seconds: 3));

    isloading.value = false;
  }
}
