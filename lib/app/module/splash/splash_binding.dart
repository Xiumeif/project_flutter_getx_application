

import 'package:get/get.dart';
import 'package:project_flutter_getx_application/app/module/splash/splash_controller.dart';


class SplashBinding extends Bindings{
  @override
  void dependencies() {
    // to bind to controller in order to make them recognize each other including view
    Get.lazyPut(() => SplashController());

  }

}