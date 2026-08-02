import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:project_flutter_getx_application/app/module/authentication/register/register_controller.dart';

import '../../../widgets/custom_button_widget.dart';
import '../../../widgets/custom_input_widgets.dart';

class RegisterView extends GetView<RegisterController> {
  const RegisterView({super.key});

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
                  hintText: "Username", label: "username"),
              CustomInputWidgets(
                  hintText: "Password", label: "password"),
              CustomInputWidgets(
                  hintText: "Confirm Password", label: "password"),
              SizedBox(height: 30,),
              CustomButtonWidget(
                label: "Register",
                onClick:(){
                },
              ),
            ],
          ),
        ),
      );
    });
  }
}
