
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:project_flutter_getx_application/app/module/splash/splash_controller.dart';


class SplashView extends GetView<SplashController> {
  const SplashView({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx((){
      return Scaffold(
        body:
            controller.loading.value == false ? Text("")

        : Center(
          child: CircularProgressIndicator(
            color: Colors.white,
          ),
        ),
        backgroundColor: Colors.amberAccent,

      );
    });
  }
}
