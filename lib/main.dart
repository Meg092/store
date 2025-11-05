import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:my_store/db_store/db_store.dart';
import 'package:my_store/pages/store_add/store_add_binding.dart';
import 'package:my_store/pages/store_add/store_add_view.dart';
import 'package:my_store/pages/store_details/store_details_binding.dart';
import 'package:my_store/pages/store_details/store_details_view.dart';
import 'package:my_store/pages/store_first/store_first_binding.dart';
import 'package:my_store/pages/store_first/store_first_view.dart';
import 'package:my_store/pages/store_manage/store_manage_binding.dart';
import 'package:my_store/pages/store_manage/store_manage_view.dart';
import 'package:my_store/pages/store_second/store_second_binding.dart';
import 'package:my_store/pages/store_second/store_second_inner.dart';
import 'package:my_store/pages/store_second/store_second_view.dart';
import 'package:my_store/pages/store_tab/store_tab_binding.dart';
import 'package:my_store/pages/store_tab/store_tab_view.dart';
import 'package:shared_preferences/shared_preferences.dart';

Color primaryColor = const Color(0xff3277fa);
Color bgColor = const Color(0xfff5f5f5);

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Get.putAsync(() => DBStore().init());
  final SharedPreferences prefs = await SharedPreferences.getInstance();
  final removeDays = prefs.getInt('removeDays');
  if (removeDays == null) {
    await prefs.setInt('removeDays', 15);
    await prefs.setBool('removeNotification', true);
  }
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      getPages: Store,
      initialRoute: '/',
      theme: ThemeData(
        useMaterial3: true,
        primaryColor: primaryColor,
        scaffoldBackgroundColor: bgColor,
        colorScheme: ColorScheme.light(
          primary: primaryColor,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.white,
          elevation: 0,
          scrolledUnderElevation: 0,
          centerTitle: true,
          titleTextStyle: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.black,
            fontSize: 20,
          ),
        ),
        bottomNavigationBarTheme: BottomNavigationBarThemeData(
          selectedItemColor: primaryColor,
          selectedLabelStyle: const TextStyle(
            fontWeight: FontWeight.bold,
          ),
          elevation: 0,
          backgroundColor: Colors.white,
        ),
        inputDecorationTheme: const InputDecorationTheme(
          border: OutlineInputBorder(
            borderSide: BorderSide.none,
            borderRadius: BorderRadius.all(Radius.circular(10)),
          ),
        ),
      ),
    );
  }
}
List<GetPage<dynamic>> Store = [
  GetPage(name: '/', page: () => StoreManageView(), binding: StoreManageBinding()),
  GetPage(name: '/storeTab', page: () => StoreTabPage(), binding: StoreTabBinding()),
  GetPage(name: '/storeFirst', page: () => StoreFirstPage(), binding: StoreFirstBinding()),
  GetPage(name: '/storeSecond', page: () => StoreSecondPage(), binding: StoreSecondBinding()),
  GetPage(name: '/storePart', page: () => StoreSecondInner()),
  GetPage(name: '/storeAdd', page: () => StoreAddPage(), binding: StoreAddBinding()),
  GetPage(name: '/storeDetails', page: () => StoreDetailsPage(), binding: StoreDetailsBinding()),
];