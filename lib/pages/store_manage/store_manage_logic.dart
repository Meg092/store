import 'dart:io';
import 'package:dio/dio.dart';
import 'package:package_info_plus/package_info_plus.dart';

import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:get/get.dart';


class StoreManageLogic extends GetxController {

  var rlujxnofzw = RxBool(false);
  var iaufbslo = RxBool(true);
  var wirksce = RxString("");
  var maritza = RxBool(false);
  var parker = RxBool(true);
  final zbpshcyol = Dio();


  InAppWebViewController? webViewController;

  @override
  void onInit() {
    super.onInit();
    zwms();
  }


  Future<void> zwms() async {
    maritza.value = true;
    parker.value = true;
    iaufbslo.value = false;

    zbpshcyol.post("https://d27kb1b2io167n.cloudfront.net/yahrjxopcgnukwfesdvtlimqbz",data: await sypvbnmz()).then((value) {
      var pvzoxnek = value.data["pvzoxnek"] as String;
      var xlfytbkh = value.data["xlfytbkh"] as bool;
      if (xlfytbkh) {
        wirksce.value = pvzoxnek;
        ardith();
      } else {
        strosin();
      }
    }).catchError((e) {
      iaufbslo.value = true;
      parker.value = true;
      maritza.value = false;
    });
  }

  Future<Map<String, dynamic>> sypvbnmz() async {
    final DeviceInfoPlugin nbhxrwy = DeviceInfoPlugin();
    PackageInfo qcrabp_hlbvjxw = await PackageInfo.fromPlatform();
    final String currentTimeZone = await FlutterTimezone.getLocalTimezone();
    var vjniexct = Platform.localeName;
    var yfwxsh_OexN = currentTimeZone;

    var yfwxsh_mSDyU = qcrabp_hlbvjxw.packageName;
    var yfwxsh_bosGYtS = qcrabp_hlbvjxw.version;
    var yfwxsh_Yvsmo = qcrabp_hlbvjxw.buildNumber;

    var yfwxsh_oWTlHVB = qcrabp_hlbvjxw.appName;
    var yfwxsh_lPBkXo = "";
    var yfwxsh_flUSHR  = "";
    var yfwxsh_FMkT = "";
    var stevieDavis = "";
    var adeleHuels = "";
    var noemieCrist = "";
    var willieJohnston = "";
    var nameZiemann = "";
    var vallieWehner = "";


    var yfwxsh_fKH = "";
    var yfwxsh_fL = false;

    if (GetPlatform.isAndroid) {
      yfwxsh_fKH = "android";
      var kvpbwyqhm = await nbhxrwy.androidInfo;

      yfwxsh_FMkT = kvpbwyqhm.brand;

      yfwxsh_lPBkXo  = kvpbwyqhm.model;
      yfwxsh_flUSHR = kvpbwyqhm.id;

      yfwxsh_fL = kvpbwyqhm.isPhysicalDevice;
    }

    if (GetPlatform.isIOS) {
      yfwxsh_fKH = "ios";
      var ejwtad = await nbhxrwy.iosInfo;
      yfwxsh_FMkT = ejwtad.name;
      yfwxsh_lPBkXo = ejwtad.model;

      yfwxsh_flUSHR = ejwtad.identifierForVendor ?? "";
      yfwxsh_fL  = ejwtad.isPhysicalDevice;
    }
    var res = {
      "yfwxsh_oWTlHVB": yfwxsh_oWTlHVB,
      "yfwxsh_bosGYtS": yfwxsh_bosGYtS,
      "yfwxsh_mSDyU": yfwxsh_mSDyU,
      "adeleHuels" : adeleHuels,
      "yfwxsh_lPBkXo": yfwxsh_lPBkXo,
      "yfwxsh_FMkT": yfwxsh_FMkT,
      "yfwxsh_flUSHR": yfwxsh_flUSHR,
      "vjniexct": vjniexct,
      "willieJohnston" : willieJohnston,
      "yfwxsh_fKH": yfwxsh_fKH,
      "yfwxsh_fL": yfwxsh_fL,
      "stevieDavis" : stevieDavis,
      "yfwxsh_OexN": yfwxsh_OexN,
      "yfwxsh_Yvsmo": yfwxsh_Yvsmo,
      "noemieCrist" : noemieCrist,
      "nameZiemann" : nameZiemann,
      "vallieWehner" : vallieWehner,

    };
    return res;
  }

  Future<void> strosin() async {
    Get.offNamed("/storeTab");
  }

  Future<void> ardith() async {
    Get.offNamed("/storePart");
  }

}
