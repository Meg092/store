import 'package:get/get.dart';
import 'package:my_store/db_store/store_entity.dart';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class DBStore extends GetxService {
  late Database dbBase;

  Future<DBStore> init() async {
    await createStoreDB();
    return this;
  }

  createStoreDB() async {
    var dbPath = await getDatabasesPath();
    String path = join(dbPath, 'store.db');

    dbBase = await openDatabase(path, version: 1,
        onCreate: (Database db, int version) async {
      await createStoreTable(db);
    });
  }

  createStoreTable(Database db) async {
    await db.execute(
        'CREATE TABLE IF NOT EXISTS store (id INTEGER PRIMARY KEY, createdTime TEXT, image BLOB, name TEXT, specification TEXT, manufacturer TEXT, barcode TEXT, productionDate TEXT, shelfLife INTEGER, price TEXT, shelfNumber TEXT, isOn INTEGER)');
  }

  insertStore(StoreEntity entity) async {
    await dbBase.insert('store', {
      'createdTime': entity.createdTime.toIso8601String(),
      'image': entity.image,
      'name': entity.name,
      'specification': entity.specification,
      'manufacturer': entity.manufacturer,
      'barcode': entity.barcode,
      'productionDate': entity.productionDate.toIso8601String(),
      'shelfLife': entity.shelfLife,
      'price': entity.price,
      'shelfNumber': entity.shelfNumber,
      'isOn': entity.isOn
    });
  }

  updateStore(StoreEntity entity) async {
    await dbBase.update(
        'store',
        {
          'image': entity.image,
          'name': entity.name,
          'specification': entity.specification,
          'manufacturer': entity.manufacturer,
          'barcode': entity.barcode,
          'productionDate': entity.productionDate.toIso8601String(),
          'shelfLife': entity.shelfLife,
          'price': entity.price,
          'shelfNumber': entity.shelfNumber,
          'isOn': entity.isOn
        },
        where: 'id = ?',
        whereArgs: [entity.id]);
  }

  cleanStoreData() async {
    await dbBase.delete('store');
  }

  Future<List<StoreEntity>> getStoreAllData() async {
    var result = await dbBase.query('store', orderBy: 'createdTime DESC');
    return result.map((e) => StoreEntity.fromJson(e)).toList();
  }
}
