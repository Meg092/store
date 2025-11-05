import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:my_store/pages/store_add/store_add_view.dart';
import 'package:my_store/pages/store_first/store_first_logic.dart';
import 'package:my_store/pages/store_first/store_first_view.dart';
import 'package:my_store/pages/store_second/store_second_view.dart';
import 'package:styled_widget/styled_widget.dart';

import '../../main.dart';
import 'store_tab_logic.dart';

class StoreTabPage extends GetView<StoreTabLogic> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageView(
        physics: const NeverScrollableScrollPhysics(),
        controller: controller.pageController,
        children: [StoreFirstPage(), StoreAddPage(), StoreSecondPage()],
      ),
      bottomNavigationBar: Obx(() => _navStoreBars()),
    );
  }

  Widget _navStoreBars() {
    return BottomNavigationBar(
      items: [
        BottomNavigationBarItem(
          icon: Icon(Icons.home, color: Colors.grey.withOpacity(0.6)),
          activeIcon: Icon(Icons.home_filled, color: primaryColor),
          label: 'Home',
        ),
        BottomNavigationBarItem(
          icon: Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
                color: primaryColor, borderRadius: BorderRadius.circular(24)),
            child: <Widget>[
              const Icon(
                Icons.add,
                color: Colors.white,
                size: 32,
              )
            ].toRow(mainAxisAlignment: MainAxisAlignment.center),
          ),
          label: '',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.settings, color: Colors.grey.withOpacity(0.6)),
          activeIcon: Icon(Icons.settings, color: primaryColor),
          label: 'Setting',
        ),
      ],
      currentIndex: controller.currentIndex.value,
      onTap: (index) {
        if (index == 1) {
          Get.toNamed('/storeAdd')?.then((_) {
            StoreFirstLogic firstLogic = Get.find<StoreFirstLogic>();
            firstLogic.getData();
          });
        } else {
          controller.currentIndex.value = index;
          controller.pageController.jumpToPage(index);
        }
      },
    );
  }
}
