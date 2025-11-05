import 'package:get/get.dart';
import 'package:my_store/pages/store_first/store_first_logic.dart';
import 'package:my_store/pages/store_second/store_second_logic.dart';

import 'store_tab_logic.dart';

class StoreTabBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => StoreTabLogic());
    Get.lazyPut(() => StoreFirstLogic());
    Get.lazyPut(() => StoreSecondLogic());
  }
}