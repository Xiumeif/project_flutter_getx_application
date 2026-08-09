import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:project_flutter_getx_application/app/module/home/home_controller.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return Scaffold(
        drawer: Drawer(
          backgroundColor: Colors.amberAccent,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Container(
                width: double.infinity,
                height: 150,
              ),
              Column(
                children: [
                  ListTile(
                    onTap: (){
                      Navigator.pop(context);
                      Get.offNamed('/posts');
                    },
                    leading: Icon(Icons.post_add, color: Colors.white,size: 32,),
                    title: Text('List Posts', style: TextStyle(color: Colors.white),),
                    trailing: Icon(Icons.navigate_next, color: Colors.white,),
                  )
                ],
              )
            ],
          ),
        ),
        backgroundColor: Colors.white,
        body: controller.loading.value == false
            ? Text("")
            : Center(child: CircularProgressIndicator(color: Colors.white)),
        appBar: AppBar(
          backgroundColor: Colors.amberAccent,
          title: Text(
            'Home',
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.w700),
          ),
          actions: [IconButton(onPressed: () {
                controller.onLogout();
              }, icon: Icon(Icons.logout, color: Colors.white),
            ),
          ],
        ),
      );
    });
  }
}
