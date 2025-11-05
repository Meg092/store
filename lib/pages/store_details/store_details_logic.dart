import 'package:get/get.dart';
import 'package:my_store/db_store/db_store.dart';
import 'package:my_store/db_store/store_entity.dart';

class StoreDetailsLogic extends GetxController {

  DBStore dbStore = Get.find();

  StoreEntity entity = Get.arguments;

  var isOne = true.obs;

  updateIsOn() async {
    isOne.value = !isOne.value;
    entity.isOn = isOne.value ? 1 : 0;
    await dbStore.updateStore(entity);
  }

  @override
  void onInit() {
    // TODO: implement onInit
    isOne.value = entity.isOn == 1 ? true : false;
    super.onInit();
  }

}
