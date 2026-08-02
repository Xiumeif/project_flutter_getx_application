import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:project_flutter_getx_application/app/cores/models/repository/auth_responsitory.dart';
import 'package:project_flutter_getx_application/app/data/access_token.dart';

class RegisterController extends GetxController {
  var usernameController = TextEditingController().obs;
  var passwordController = TextEditingController().obs;
  var comfirmController = TextEditingController().obs ;
  var loading = false.obs;
  final authRepository = Get.find<AuthRepository>();

  Future<void> onSignUp() async {
    var username = usernameController.value.text;
    var password = passwordController.value.text;

    if (username.isEmpty) {
      Get.snackbar("Error", "Username is required");
      return;
    }
    if (password.isEmpty) {
      Get.snackbar("Error", "Password is required");
      return;
    }
    loading.value = true;
    await Future.delayed(Duration(seconds: 2));
    loading.value = false;

    //Get.offNamed("/home");
  }
}