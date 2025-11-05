import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:my_store/main.dart';
import 'package:my_store/pages/store_add/store_text_field.dart';
import 'package:styled_widget/styled_widget.dart';

import 'store_add_logic.dart';

class StoreAddPage extends GetView<StoreAddLogic> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(controller.entity == null ? "Add store" : "Edit store"),
      ),
      body: SizedBox(
        width: double.infinity,
        height: double.infinity,
        child: SafeArea(
            child: <Widget>[
          Expanded(child: GetBuilder<StoreAddLogic>(builder: (_) {
            return SingleChildScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              child: <Widget>[
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Container(
                    width: 108,
                    height: 108,
                    child: controller.image == null
                        ? <Widget>[
                            const Icon(
                              Icons.photo,
                              size: 30,
                              color: Color(0xffdedede),
                            ),
                            const SizedBox(
                              height: 5,
                            ),
                            Container(
                              width: 96,
                              height: 30,
                              alignment: Alignment.center,
                              child: const Text(
                                'Upload photo',
                                style: TextStyle(fontSize: 12),
                              ),
                            ).decorated(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(6))
                          ].toColumn(
                            mainAxisAlignment: MainAxisAlignment.center)
                        : Image.memory(
                            controller.image!,
                            fit: BoxFit.cover,
                          ),
                  )
                      .decorated(
                          color: bgColor,
                          borderRadius: BorderRadius.circular(8))
                      .gestures(onTap: () {
                    controller.imageSelected();
                  }),
                ),
                const SizedBox(
                  height: 10,
                ),
                SizedBox(
                  height: 40,
                  child: <Widget>[
                    const Text(
                      'Product name',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    Expanded(
                        child: StoreTextField(
                            value: controller.name,
                            textAlign: TextAlign.end,
                            maxLength: 20,
                            onChange: (v) {
                              controller.name = v;
                            }))
                  ].toRow(),
                ),
                Divider(
                  height: 15,
                  color: Colors.grey[300],
                ),
                SizedBox(
                  height: 40,
                  child: <Widget>[
                    const Text(
                      'Specification',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    Expanded(
                        child: StoreTextField(
                            value: controller.specification,
                            textAlign: TextAlign.end,
                            maxLength: 20,
                            onChange: (v) {
                              controller.specification = v;
                            }))
                  ].toRow(),
                ),
                Divider(
                  height: 15,
                  color: Colors.grey[300],
                ),
                SizedBox(
                  height: 40,
                  child: <Widget>[
                    const Text(
                      'Manufacturer',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    Expanded(
                        child: StoreTextField(
                            value: controller.manufacturer,
                            textAlign: TextAlign.end,
                            maxLength: 20,
                            onChange: (v) {
                              controller.manufacturer = v;
                            }))
                  ].toRow(),
                ),
                Divider(
                  height: 15,
                  color: Colors.grey[300],
                ),
                SizedBox(
                  height: 40,
                  child: <Widget>[
                    const Text(
                      'Barcode',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    Expanded(
                        child: StoreTextField(
                            value: controller.barcode,
                            textAlign: TextAlign.end,
                            keyboardType: TextInputType.number,
                            isInteger: true,
                            maxLength: 20,
                            onChange: (v) {
                              controller.barcode = v;
                            }))
                  ].toRow(),
                ),
                Divider(
                  height: 15,
                  color: Colors.grey[300],
                ),
                Container(
                  height: 40,
                  color: Colors.transparent,
                  child: <Widget>[
                    const Text(
                      'Production date',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    Expanded(
                        child: <Widget>[
                      Expanded(
                          child: IgnorePointer(
                        child: StoreTextField(
                          hintText: 'Select date',
                            value: controller.productionDateStr,
                            textAlign: TextAlign.end,
                            onChange: (_) {}),
                      )),
                      const Icon(
                        Icons.keyboard_arrow_right,
                        size: 25,
                        color: Colors.grey,
                      )
                    ].toRow())
                  ].toRow(),
                ).gestures(onTap: (){
                  controller.selectProductionDate();
                }),
                Divider(
                  height: 15,
                  color: Colors.grey[300],
                ),
                SizedBox(
                  height: 40,
                  child: <Widget>[
                    const Text(
                      'Shelf life',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    Expanded(
                        child: <Widget>[
                          Expanded(
                              child: StoreTextField(
                                  value: controller.shelfLife,
                                  isInteger: true,
                                  keyboardType: TextInputType.number,
                                  maxLength: 4,
                                  textAlign: TextAlign.end,
                                  onChange: (v) {
                                    controller.shelfLife = v;
                                  })),
                          const Text('Day')
                        ].toRow())
                  ].toRow(),
                ),
                Divider(
                  height: 15,
                  color: Colors.grey[300],
                ),
                SizedBox(
                  height: 40,
                  child: <Widget>[
                    const Text(
                      'Retail price',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    Expanded(
                        child: StoreTextField(
                            value: controller.price,
                            textAlign: TextAlign.end,
                            isNumber: true,
                            keyboardType:const TextInputType.numberWithOptions(decimal: true),
                            maxLength: 20,
                            onChange: (v) {
                              controller.price = v;
                            }))
                  ].toRow(),
                ),
                Divider(
                  height: 15,
                  color: Colors.grey[300],
                ),
                SizedBox(
                  height: 40,
                  child: <Widget>[
                    const Text(
                      'Shelf number',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    Expanded(
                        child: StoreTextField(
                            value: controller.shelfNumber,
                            textAlign: TextAlign.end,
                            isInteger:  true,
                            keyboardType: TextInputType.number,
                            maxLength: 20,
                            onChange: (v) {
                              controller.shelfNumber = v;
                            }))
                  ].toRow(),
                ),
                Divider(
                  height: 15,
                  color: Colors.grey[300],
                ),
              ].toColumn(),
            ).marginSymmetric(horizontal: 15);
          })),
          const SizedBox(
            height: 10,
          ),
          Container(
            width: 232,
            height: 50,
            alignment: Alignment.center,
            child: Text(
              controller.entity == null ? "Add" : "Edit",
              style: const TextStyle(
                  color: Colors.white, fontWeight: FontWeight.bold),
            ),
          )
              .decorated(
                  color: primaryColor, borderRadius: BorderRadius.circular(25))
              .gestures(onTap: () {
                controller.addData();
          })
        ].toColumn()),
      ),
    );
  }
}
