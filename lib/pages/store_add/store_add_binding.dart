import 'package:get/get.dart';

import 'store_add_logic.dart';

class StoreAddBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => StoreAddLogic());
  }
}