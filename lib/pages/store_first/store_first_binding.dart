import 'package:get/get.dart';

import 'store_first_logic.dart';

class StoreFirstBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => StoreFirstLogic());
  }
}