import 'package:get/get.dart';

import 'store_manage_logic.dart';

class StoreManageBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(
      StoreManageLogic(),
      permanent: true,
    );
  }
}
