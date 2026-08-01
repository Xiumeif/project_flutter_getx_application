import 'package:get/get.dart';
import 'package:project_flutter_getx_application/app/module/home/home_controller.dart';

class HomeBinding extends Bindings{
  @override
  void dependencies() {
    Get.lazyPut(()=> HomeController());
  }
}