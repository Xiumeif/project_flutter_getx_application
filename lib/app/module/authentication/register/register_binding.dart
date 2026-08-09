import 'package:get/get.dart';
import 'package:project_flutter_getx_application/app/module/authentication/register/register_controller.dart';

class  RegisterBinding extends Bindings{
  @override
  void dependencies() {
    Get.lazyPut(()=> RegisterController());
  }

}