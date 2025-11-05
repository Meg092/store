import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:my_store/pages/store_add/store_text_field.dart';
import 'package:my_store/pages/store_first/store_first_logic.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:styled_widget/styled_widget.dart';

import '../../main.dart';

class StoreSecondLogic extends GetxController {
  var removeDays = 15.obs;
  var removeNotification = true.obs;
  var appVersion = '1.0.0'.obs;

  addData() async {
    String title = removeDays.value.toString();
    Get.dialog(AlertDialog(
      title: const Text(
        'Expiry removal configuration',
        textAlign: TextAlign.center,
      ),
      content: SizedBox(
        width: 300,
        height: 160,
        child: <Widget>[
          Divider(
            height: 15,
            color: Colors.grey[300],
          ),
          SizedBox(
            height: 40,
            child: <Widget>[
              const Text(
                'Days of removal',
                style: TextStyle(color: Colors.grey),
              ),
              Expanded(
                  child: StoreTextField(
                      value: title,
                      textAlign: TextAlign.end,
                      isInteger: true,
                      maxLength: 3,
                      onChange: (v) {
                        title = v;
                      }))
            ].toRow(),
          ),
          Divider(
            height: 15,
            color: Colors.grey[300],
          ),
          const SizedBox(
            height: 30,
          ),
          Container(
            width: 300,
            height: 50,
            alignment: Alignment.center,
            child: const Text(
              'Set',
              style:
                  TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
            ),
          )
              .decorated(
                  color: primaryColor, borderRadius: BorderRadius.circular(25))
              .gestures(onTap: () async {
            final SharedPreferences prefs =
                await SharedPreferences.getInstance();
            final removeDayNum = int.parse(title);
            if (removeDayNum < 1) {
              Fluttertoast.showToast(msg: 'Please enter a valid number');
              return;
            }
            if (removeDayNum > 100) {
              Fluttertoast.showToast(msg: 'Please enter a less 100 number');
              return;
            }
            removeDays.value = removeDayNum;
            await prefs.setInt('removeDays', removeDayNum);
            StoreFirstLogic firstLogic = Get.find();
            firstLogic.getData();
            Get.back();
          })
        ].toColumn(),
      ),
    ));
  }

  @override
  void onInit() async {
    // TODO: implement onInit
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    removeDays.value = prefs.getInt('removeDays') ?? 15;
    removeNotification.value = prefs.getBool('removeNotification') ?? true;
    var info = await PackageInfo.fromPlatform();
    appVersion.value = info.version;
    super.onInit();
  }
}
