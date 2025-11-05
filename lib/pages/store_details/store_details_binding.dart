import 'package:get/get.dart';

import 'store_details_logic.dart';

class StoreDetailsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => StoreDetailsLogic());
  }
}