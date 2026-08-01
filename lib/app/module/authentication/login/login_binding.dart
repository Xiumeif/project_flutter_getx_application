import 'package:get/get.dart';
import 'package:project_flutter_getx_application/app/module/authentication/login/login_controller.dart';

class LoginBinding extends Bindings{
  @override
  void dependencies() {
    Get.lazyPut(()=> LoginController());
  }

}