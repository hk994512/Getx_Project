import 'package:get/get.dart';

class DetailsController extends GetxController {
  var fav = 0.obs;

  void lovedItems() {
    if (fav.value == 1) {
      Get.snackbar("Loved it", "You already loved it");
    } else {
      fav.value++;
      Get.snackbar("Loved it", "You just loved it");
    }
  }
}
