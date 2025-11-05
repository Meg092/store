import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:my_store/main.dart';
import 'package:my_store/pages/store_add/store_text_field.dart';
import 'package:my_store/pages/store_first/first_item.dart';
import 'package:styled_widget/styled_widget.dart';

import 'store_first_logic.dart';

class StoreFirstPage extends GetView<StoreFirstLogic> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My store'),
      ),
      body: SizedBox(
        width: double.infinity,
        height: double.infinity,
        child: SafeArea(
            child: <Widget>[
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(15),
            child: <Widget>[
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(horizontal: 15),
                height: 40,
                child: <Widget>[
                  const Icon(
                    Icons.search,
                    size: 30,
                    color: Colors.grey,
                  ),
                  Expanded(
                      child: StoreTextField(
                          value: controller.searchText,
                          maxLength: 10,
                          onChange: (v) async {
                            controller.searchText = v;
                            await controller.getData();
                          }))
                ].toRow(),
              ).decorated(
                  color: const Color(0xfff2f2f2),
                  borderRadius: BorderRadius.circular(20)),
              const SizedBox(
                height: 10,
              ),
              <Widget>[
                Container(
                  color: Colors.transparent,
                  child: <Widget>[
                    Obx(() {
                      return Text(controller.typeTitles[controller.type.value]);
                    }),
                    const Icon(
                      Icons.keyboard_arrow_down,
                      size: 25,
                      color: Colors.grey,
                    )
                  ].toRow(),
                ).gestures(onTap: () {
                  controller.selectType();
                }),
                <Widget>[
                  Container(
                    color: Colors.transparent,
                    child: <Widget>[
                      Obx(() {
                        return Text(
                          'Product',
                          style: TextStyle(
                              color: controller.productType.value == 0
                                  ? Colors.black
                                  : primaryColor),
                        );
                      }),
                      <Widget>[
                        Obx(() {
                          return Icon(
                            Icons.arrow_drop_up,
                            size: 12,
                            color: controller.productType.value == 1
                                ? Colors.black
                                : Colors.grey,
                          );
                        }),
                        Obx(() {
                          return Icon(
                            Icons.arrow_drop_down,
                            size: 12,
                            color: controller.productType.value == 2
                                ? Colors.black
                                : Colors.grey,
                          );
                        })
                      ].toColumn(mainAxisSize: MainAxisSize.min)
                    ].toRow(),
                  ).gestures(onTap: () async {
                    if (controller.productType.value == 0) {
                      controller.productType.value = 1;
                    } else if (controller.productType.value == 1) {
                      controller.productType.value = 2;
                    } else {
                      controller.productType.value = 0;
                    }
                    await controller.getData();
                  }),
                  const SizedBox(
                    width: 10,
                  ),
                  Container(
                    color: Colors.transparent,
                    child: <Widget>[
                      Obx(() {
                        return Text(
                          'Entering',
                          style: TextStyle(
                              color: controller.createdType.value == 0
                                  ? Colors.black
                                  : primaryColor),
                        );
                      }),
                      <Widget>[
                        Obx(() {
                          return Icon(
                            Icons.arrow_drop_up,
                            size: 12,
                            color: controller.createdType.value == 1
                                ? Colors.black
                                : Colors.grey,
                          );
                        }),
                        Obx(() {
                          return Icon(
                            Icons.arrow_drop_down,
                            size: 12,
                            color: controller.createdType.value == 2
                                ? Colors.black
                                : Colors.grey,
                          );
                        })
                      ].toColumn(mainAxisSize: MainAxisSize.min)
                    ].toRow(),
                  ).gestures(onTap: () async {
                    if (controller.createdType.value == 0) {
                      controller.createdType.value = 1;
                    } else if (controller.createdType.value == 1) {
                      controller.createdType.value = 2;
                    } else {
                      controller.createdType.value = 0;
                    }
                    await controller.getData();
                  }),
                  const SizedBox(
                    width: 10,
                  ),
                  Container(
                    color: Colors.transparent,
                    child: <Widget>[
                      Obx(() {
                        return Text(
                          'Out date',
                          style: TextStyle(
                              color: controller.outType.value == 0
                                  ? Colors.black
                                  : primaryColor),
                        );
                      }),
                      <Widget>[
                        Obx(() {
                          return Icon(
                            Icons.arrow_drop_up,
                            size: 12,
                            color: controller.outType.value == 1
                                ? Colors.black
                                : Colors.grey,
                          );
                        }),
                        Obx(() {
                          return Icon(
                            Icons.arrow_drop_down,
                            size: 12,
                            color: controller.outType.value == 2
                                ? Colors.black
                                : Colors.grey,
                          );
                        })
                      ].toColumn(mainAxisSize: MainAxisSize.min)
                    ].toRow(),
                  ).gestures(onTap: () async {
                    if (controller.outType.value == 0) {
                      controller.outType.value = 1;
                    } else if (controller.outType.value == 1) {
                      controller.outType.value = 2;
                    } else {
                      controller.outType.value = 0;
                    }
                    await controller.getData();
                  })
                ].toRow(mainAxisAlignment: MainAxisAlignment.end)
              ].toRow(mainAxisAlignment: MainAxisAlignment.spaceBetween)
            ].toColumn(),
          ).decorated(color: Colors.white),
          Expanded(child: Obx(() {
            return controller.list.isEmpty
                ? const Center(
                    child: Text('No data'),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.all(15),
                    itemCount: controller.list.length,
                    itemBuilder: (_, index) {
                      final entity = controller.list[index];
                      return FirstItem(entity, () {
                        Get.toNamed('/storeDetails', arguments: entity)
                            ?.then((_) {
                          controller.getData();
                        });
                      });
                    });
          }))
        ].toColumn()),
      ),
    );
  }
}
