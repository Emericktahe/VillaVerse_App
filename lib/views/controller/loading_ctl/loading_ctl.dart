import 'package:get/get.dart';
import 'package:villaverse/views/static/welcome/welcome_page.dart';

class LoadingController extends GetxController {
  @override
  void onInit() {
    super.onInit();
    goToHome();
    // goToWelcome();
  }

  void goToHome() {
    Future.delayed(const Duration(seconds: 5), () {
      Get.off(() => const WelcomePage());
    });
  }
}
