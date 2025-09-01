import 'package:flutter/material.dart';
import 'package:get/get.dart';

class RootController extends GetxController {
  static RootController get to => Get.find();

  bool isNavBarVisible = true;

  void navBarShow() {
    if (isNavBarVisible == true) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      isNavBarVisible = true;
      update();
    });
  }

  void navBarHide() {
    if (isNavBarVisible == false) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      isNavBarVisible = false;
      update();
    });
  }
}
