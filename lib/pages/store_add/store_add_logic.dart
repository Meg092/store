import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:flutter_cupertino_datetime_picker/flutter_cupertino_datetime_picker.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:my_store/db_store/db_store.dart';
import 'package:my_store/db_store/store_entity.dart';

class StoreAddLogic extends GetxController {
  DBStore dbStore = Get.find();

  StoreEntity? entity = Get.arguments;

  Uint8List? image;
  String name = '';
  String specification = '';
  String manufacturer = '';
  String barcode = '';
  DateTime? productionDate;
  String productionDateStr = '';
  String shelfLife = '';
  String price = '';
  String shelfNumber = '';

  void imageSelected() async {
    final picker = ImagePicker();
    try {
      final pickedFile = await picker.pickImage(
          imageQuality: 90, maxWidth: 1024, source: ImageSource.gallery);
      if (pickedFile != null) {
        final imageBytes = await pickedFile.readAsBytes();
        image = imageBytes;
        update();
      }
    } catch (e) {
      Fluttertoast.showToast(
          msg: 'Please check album permissions or select a new image');
      return;
    }
  }

  void selectProductionDate() async {
    DatePicker.showDatePicker(Get.context!, onConfirm: (date, list) {
      productionDate = date;
      productionDateStr = DateFormat('MM/dd/yyyy').format(date);
      update();
    });
  }

  void addData() async {
    FocusScope.of(Get.context!).requestFocus(FocusNode());
    if (image == null) {
      Fluttertoast.showToast(msg: 'Please select an image');
      return;
    }
    if (name.isEmpty) {
      Fluttertoast.showToast(msg: 'Please enter a name');
      return;
    }
    if (specification.isEmpty) {
      Fluttertoast.showToast(msg: 'Please enter a specification');
      return;
    }
    if (manufacturer.isEmpty) {
      Fluttertoast.showToast(msg: 'Please enter a manufacturer');
      return;
    }
    if (barcode.isEmpty) {
      Fluttertoast.showToast(msg: 'Please enter a barcode');
      return;
    }
    if (productionDate == null) {
      Fluttertoast.showToast(msg: 'Please select a production date');
      return;
    }
    if (shelfLife.isEmpty) {
      Fluttertoast.showToast(msg: 'Please enter a shelf life');
      return;
    }
    if (price.isEmpty) {
      Fluttertoast.showToast(msg: 'Please enter a retail price');
      return;
    }
    if (shelfNumber.isEmpty) {
      Fluttertoast.showToast(msg: 'Please enter a shelf number');
      return;
    }
    int shelfLifeInt = int.parse(shelfLife);
    shelfLife = shelfLifeInt.toString();
    update();
    if (shelfLifeInt <= 0) {
      Fluttertoast.showToast(msg: 'Shelf life must be greater than 0');
      return;
    }
    num priceNum = num.parse(price);
    price = priceNum.toStringAsFixed(2);
    update();
    if (priceNum <= 0) {
      Fluttertoast.showToast(msg: 'Retail price must be greater than 0');
      return;
    }
    if (entity == null) {
      await dbStore.insertStore(StoreEntity(
          id: 0,
          createdTime: DateTime.now(),
          image: image!,
          name: name,
          specification: specification,
          manufacturer: manufacturer,
          barcode: barcode,
          productionDate: productionDate!,
          shelfLife: shelfLifeInt,
          price: price,
          shelfNumber: shelfNumber,
          isOn: 1));
      Get.back();
    } else {
      StoreEntity currentEntity = StoreEntity(
          id: entity!.id,
          createdTime: entity!.createdTime,
          image: image!,
          name: name,
          specification: specification,
          manufacturer: manufacturer,
          barcode: barcode,
          productionDate: productionDate!,
          shelfLife: shelfLifeInt,
          price: price,
          shelfNumber: shelfNumber,
          isOn: entity!.isOn);
      await dbStore.updateStore(currentEntity);
      Get.back(result: currentEntity);
    }
  }

  @override
  void onInit() {
    // TODO: implement onInit
    if (entity != null) {
      image = entity!.image;
      name = entity!.name;
      specification = entity!.specification;
      manufacturer = entity!.manufacturer;
      barcode = entity!.barcode;
      productionDate = entity!.productionDate;
      productionDateStr = DateFormat('MM/dd/yyyy').format(entity!.productionDate);
      shelfLife = entity!.shelfLife.toString();
      price = entity!.price.toString();
      shelfNumber = entity!.shelfNumber;
      update();
    }
    super.onInit();
  }
}
