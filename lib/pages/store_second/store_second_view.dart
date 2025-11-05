import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:styled_widget/styled_widget.dart';

import 'store_second_logic.dart';

class StoreSecondPage extends GetView<StoreSecondLogic> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Setting'),
      ),
      body: SizedBox(
        width: double.infinity,
        height: double.infinity,
        child: SafeArea(
            child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          child: <Widget>[
            Container(
              width: double.infinity,
              height: 50,
              padding: const EdgeInsets.symmetric(horizontal: 15),
              child: <Widget>[
                Image.asset('assets/icon0.png'),
                const SizedBox(
                  width: 10,
                ),
                const Expanded(
                    child: Text(
                  'Expiry removal configuration',
                  style: TextStyle(fontWeight: FontWeight.w500),
                )),
                const SizedBox(
                  width: 10,
                ),
                <Widget>[
                  Obx(() {
                    return Text(
                      '${controller.removeDays.value} days',
                      style: const TextStyle(fontWeight: FontWeight.w500),
                    );
                  }),
                  const Icon(
                    Icons.keyboard_arrow_right,
                    size: 25,
                    color: Colors.grey,
                  )
                ].toRow()
              ].toRow(),
            ).decorated(
                color: Colors.white, borderRadius: BorderRadius.circular(10)).gestures(onTap: (){
                  controller.addData();
            }),
            const SizedBox(
              height: 10,
            ),
            Container(
              width: double.infinity,
              height: 50,
              padding: const EdgeInsets.symmetric(horizontal: 15),
              child: <Widget>[
                Image.asset('assets/icon1.png'),
                const SizedBox(
                  width: 10,
                ),
                const Expanded(
                    child: Text(
                  'Expiry Notice',
                  style: TextStyle(fontWeight: FontWeight.w500),
                )),
                const SizedBox(
                  width: 10,
                ),
                Obx(() {
                  return Switch(
                      value: controller.removeNotification.value,
                      activeTrackColor: Colors.green,
                      onChanged: (v) async {
                        controller.removeNotification.value = v;
                        final SharedPreferences prefs =
                            await SharedPreferences.getInstance();
                        await prefs.setBool('removeNotification', v);
                      });
                })
              ].toRow(),
            ).decorated(
                color: Colors.white, borderRadius: BorderRadius.circular(10)),
            const SizedBox(
              height: 10,
            ),
            Container(
              height: 50,
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 15),
              child: <Widget>[
                const Text(
                  'App version',
                  style: TextStyle(fontWeight: FontWeight.w500),
                ),
                Obx(() {
                  return Text(
                    controller.appVersion.value,
                    style: const TextStyle(fontSize: 12, color: Colors.grey),
                  );
                })
              ].toRow(mainAxisAlignment: MainAxisAlignment.spaceBetween),
            ).decorated(
                color: Colors.white, borderRadius: BorderRadius.circular(10))
          ].toColumn(),
        ).marginAll(15)),
      ),
    );
  }
}
