import 'package:get/get.dart';

class PaymentController extends GetxController {
  int selectedIndex = -1;

  void selectCard(int index) {
    selectedIndex = index;
    update();
  }
}
