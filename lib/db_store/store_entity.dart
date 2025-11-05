import 'dart:typed_data';

import 'package:intl/intl.dart';

class StoreEntity {
  int id;
  DateTime createdTime;
  Uint8List image;
  String name;
  String specification;
  String manufacturer;
  String barcode;
  DateTime productionDate;
  int shelfLife;
  String price;
  String shelfNumber;
  int isOn;

  StoreEntity({
    required this.id,
    required this.createdTime,
    required this.image,
    required this.name,
    required this.specification,
    required this.manufacturer,
    required this.barcode,
    required this.productionDate,
    required this.shelfLife,
    required this.price,
    required this.shelfNumber,
    required this.isOn,
  });

  factory StoreEntity.fromJson(Map<String, dynamic> json) {
    return StoreEntity(
      id: json['id'],
      createdTime: DateTime.parse(json['createdTime']),
      image: json['image'],
      name: json['name'],
      specification: json['specification'],
      manufacturer: json['manufacturer'],
      barcode: json['barcode'],
      productionDate: DateTime.parse(json['productionDate']),
      shelfLife: json['shelfLife'],
      price: json['price'],
      shelfNumber: json['shelfNumber'],
      isOn: json['isOn'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'createdTime': createdTime.toIso8601String(),
      'image': image,
      'name': name,
      'specification': specification,
      'manufacturer': manufacturer,
      'barcode': barcode,
      'productionDate': productionDate.toIso8601String(),
      'shelfLife': shelfLife,
      'price': price,
      'shelfNumber': shelfNumber,
      'isOn': isOn,
    };
  }

  String get createdTimeStr => DateFormat('MM/dd/yyyy').format(createdTime);

  String get productionDateStr => DateFormat('MM/dd/yyyy').format(productionDate);

  String get outDateStr => DateFormat('MM/dd/yyyy').format(productionDate.add(Duration(days: shelfLife)));

  DateTime get outDate => productionDate.add(Duration(days: shelfLife));

  bool get isOut => DateTime.now().isAfter(outDate);

}