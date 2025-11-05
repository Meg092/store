import 'dart:async';

import 'package:bottom_picker/bottom_picker.dart';
import 'package:flutter/cupertino.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:my_store/db_store/db_store.dart';
import 'package:my_store/db_store/store_entity.dart';
import 'package:shared_preferences/shared_preferences.dart';

class StoreFirstLogic extends GetxController {
  DBStore dbStore = Get.find();

  Timer? _timer;

  int removeDays = 15;
  bool removeNoti = true;

  final typeTitles = ['All', 'In stock', 'Sold out'];

  var type = 0.obs;
  var productType = 0.obs;
  var createdType = 0.obs;
  var outType = 0.obs;
  String searchText = '';

  var list = <StoreEntity>[].obs;

  List<StoreEntity> fuzzySearchByName(
      List<StoreEntity> stores, String keyword) {
    if (keyword.isEmpty) {
      return stores;
    }

    return stores
        .where(
            (store) => store.name.toLowerCase().contains(keyword.toLowerCase()))
        .toList();
  }

  getData() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    removeDays = prefs.getInt('removeDays') ?? 15;
    removeNoti = prefs.getBool('removeNotification') ?? true;
    var result = await dbStore.getStoreAllData();
    if (type.value == 1) {
      result = result.where((store) {
        return store.isOn == 1;
      }).toList();
    } else if (type.value == 2) {
      result = result.where((store) {
        return store.isOn == 0;
      }).toList();
    }
    if (productType.value == 1) {
      result.sort((a, b) => a.productionDate.compareTo(b.productionDate));
    } else if (productType.value == 2) {
      result.sort((a, b) => b.productionDate.compareTo(a.productionDate));
    }
    if (createdType.value == 1) {
      result.sort((a, b) => a.createdTime.compareTo(b.createdTime));
    } else if (createdType.value == 2) {
      result.sort((a, b) => b.createdTime.compareTo(a.createdTime));
    }
    if (outType.value == 1) {
      result.sort((a, b) => a.outDate.compareTo(b.outDate));
    } else if (outType.value == 2) {
      result.sort((a, b) => b.outDate.compareTo(a.outDate));
    }
    result = fuzzySearchByName(result, searchText);
    list.value = result;
    await startTimer();
  }

  void selectType() {
    BottomPicker(
      pickerTitle: const Text(''),
      items: typeTitles.map((e) => Text(e)).toList(),
      onSubmit: (index) async {
        type.value = index;
        await getData();
      },
    ).show(Get.context!);
  }

  startTimer() async {
    _timer?.cancel();
    _timer = null;
    _timer = Timer.periodic(const Duration(seconds: 10), (timer) async {
      for (var store in list.value) {
        if (store.outDate
                .isAfter(DateTime.now().subtract(Duration(days: removeDays))) &&
            store.isOn == 1 &&
            removeNoti) {
          Fluttertoast.showToast(
              msg: '${store.name} is out of $removeDays days');
          store.isOn = 0;
          await dbStore.updateStore(store);
          await getData();
          break;
        }
      }
    });
  }

  @override
  void onInit() async {
    // TODO: implement onInit
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    removeDays = prefs.getInt('removeDays') ?? 15;
    await getData();
    super.onInit();
  }
}
