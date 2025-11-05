import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:styled_widget/styled_widget.dart';

import '../../main.dart';
import 'store_details_logic.dart';

class StoreDetailsPage extends GetView<StoreDetailsLogic> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Details'),
      ),
      body: SizedBox(
        width: double.infinity,
        height: double.infinity,
        child: SafeArea(
            child: GetBuilder<StoreDetailsLogic>(builder: (_) {
              return SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                child: <Widget>[
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(12),
                    child: <Widget>[
                      Image.memory(
                        controller.entity.image,
                        width: double.infinity,
                        height: 240,
                        fit: BoxFit.cover,
                      ),
                      Text(
                        controller.entity.name,
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      Text(
                        controller.entity.specification,
                        style: const TextStyle(
                            color: Colors.grey, fontSize: 12),
                      ),
                      Text(
                        controller.entity.manufacturer,
                        style: const TextStyle(
                            color: Colors.grey, fontSize: 12),
                      ),
                      <Widget>[
                        const Text(
                          'Bar code',
                          style: TextStyle(fontSize: 12),
                        ),
                        const SizedBox(
                          width: 8,
                        ),
                        Expanded(
                            child: Text(
                              controller.entity.barcode,
                              style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: primaryColor),
                            ))
                      ].toRow(),
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(12),
                        child: <Widget>[
                          <Widget>[
                            Text(
                              '${controller.entity.shelfLife}Days',
                              style: const TextStyle(
                                  color: Colors.red,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16),
                            ),
                            const Text(
                              'Shelf life',
                              style: TextStyle(
                                  fontSize: 12, color: Colors.grey),
                            )
                          ].toColumn(),
                          <Widget>[
                            Text(
                              controller.entity.price,
                              style: const TextStyle(
                                  fontWeight: FontWeight.bold, fontSize: 16),
                            ),
                            const Text(
                              'Retail price',
                              style: TextStyle(
                                  fontSize: 12, color: Colors.grey),
                            )
                          ].toColumn(),
                          <Widget>[
                            Text(
                              controller.entity.shelfNumber,
                              style: const TextStyle(
                                  fontWeight: FontWeight.bold, fontSize: 16),
                            ),
                            const Text(
                              'Shelf number',
                              style: TextStyle(
                                  fontSize: 12, color: Colors.grey),
                            )
                          ].toColumn()
                        ].toRow(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween),
                      )
                          .decorated(
                          color: const Color(0xfff2f2f2),
                          borderRadius: BorderRadius.circular(10))
                          .marginSymmetric(vertical: 10),
                      <Widget>[
                        const Text(
                          'Shelf status',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        Obx(() {
                          return Switch(
                              value: controller.isOne.value,
                              activeTrackColor: Colors.green,
                              onChanged: (v) async {
                                await controller.updateIsOn();
                              });
                        })
                      ].toRow(mainAxisAlignment: MainAxisAlignment.spaceBetween)
                    ].toColumn(crossAxisAlignment: CrossAxisAlignment.start),
                  ).decorated(color: Colors.white),
                  const SizedBox(
                    height: 40,
                  ),
                  Container(
                    width: 232,
                    height: 50,
                    alignment: Alignment.center,
                    child: const Text(
                      'Revise',
                      style:
                      TextStyle(
                          color: Colors.white, fontWeight: FontWeight.bold),
                    ),
                  )
                      .decorated(
                      color: primaryColor,
                      borderRadius: BorderRadius.circular(25))
                      .gestures(onTap: () {
                    Get.toNamed('/storeAdd',
                        arguments: controller.entity)?.then((value) {
                      print(value);
                      if (value != null) {
                        controller.entity = value;
                        controller.update();
                      }
                    });
                  })
                ].toColumn(),
              );
            })),
      ),
    );
  }
}
