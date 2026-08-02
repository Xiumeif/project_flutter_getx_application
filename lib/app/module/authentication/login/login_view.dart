
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:project_flutter_getx_application/app/module/authentication/login/login_controller.dart';
import 'package:project_flutter_getx_application/app/widgets/custom_button_widget.dart';
import 'package:project_flutter_getx_application/app/widgets/custom_input_widgets.dart';

class LoginView extends GetView<LoginController> {
  const LoginView({super.key});
  @override
  Widget build(BuildContext context) {
    return Obx((){
      return Scaffold(
        appBar: AppBar(
          title: Text('Login', style: TextStyle(color: Colors.white)),
          iconTheme: IconThemeData(),
          backgroundColor: Colors.amberAccent,
        ),
        body: Container(
            padding: EdgeInsets.symmetric(vertical: 16, horizontal: 35),
            child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CustomInputWidgets(
                  controller: controller.usernameController.value,
                    hintText: "Username", label: "username"),
                  CustomInputWidgets(
                    controller: controller.passwordController.value,
                    hintText: "Password", label: "password"),
                  SizedBox(height: 30,),
                  CustomButtonWidget(
                    loading: controller.loading.value,
                    label: "Login",
                    onClick:(){
                      controller.onLogin();
                    },
                ),
                  SizedBox(height: 10,),
                  Center(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text("Don't have any accounts?"),
                        TextButton(onPressed: (
                            //
                            ){},
                            child: const Text('Sign up'))
                      ],
                    ),
                    
                  )
              ],
            ),
        ),
      );
    });
  }
}
