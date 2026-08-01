import 'package:get/get.dart';
import 'package:project_flutter_getx_application/app/data/access_token.dart';
import 'package:project_flutter_getx_application/app/module/authentication/login/login_view.dart';

class SplashController extends GetxController{

  var loading = true.obs;
  @override
  void onInit() {
    _CheckLogin();
    super.onInit();
  }
  void _CheckLogin() async{
    loading.value = true;
    await Future.delayed(Duration(seconds: 3));
    loading.value = false;
    if(AccessToken.getToken().isNotEmpty){
      Get.offNamed("/home");
    } else {
      Get.offNamed("/login");
    }
  }

}