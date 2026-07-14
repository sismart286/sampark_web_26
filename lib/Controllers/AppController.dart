import 'dart:developer';

import 'package:get/get.dart';

import 'dart:html' as html;

class AppController extends GetxController {
  String appUrl =
      "https://github.com/sismart286/sampark_app_26/releases/download/1.1/app-release.apk";
  String apkName = "Sampark_2026.apk";

  Future downloadApk() async {
    try {
      final anchor = html.AnchorElement(href: appUrl)..download = apkName;

      html.document.body!.children.add(anchor);
      anchor.click();
      html.document.body!.children.remove(anchor);
    } catch (e) {
      log("AppController error: $e");
    }
  }
}
