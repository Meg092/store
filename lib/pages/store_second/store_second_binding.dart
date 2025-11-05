import 'package:get/get.dart';

import 'store_second_logic.dart';

class StoreSecondBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => StoreSecondLogic());
  }
}