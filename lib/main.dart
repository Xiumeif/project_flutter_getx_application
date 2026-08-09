import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:project_flutter_getx_application/app/cores/models/network/api_network_service.dart';
import 'package:project_flutter_getx_application/app/cores/models/network/api_network_service_impl.dart';
import 'package:project_flutter_getx_application/app/cores/models/repository/auth_responsitory.dart';
import 'package:project_flutter_getx_application/app/cores/models/repository/repository_service_impl.dart';
import 'package:project_flutter_getx_application/app/module/authentication/login/login_binding.dart';
import 'package:project_flutter_getx_application/app/module/authentication/login/login_view.dart';
import 'package:project_flutter_getx_application/app/module/authentication/register/register_binding.dart';
import 'package:project_flutter_getx_application/app/module/authentication/register/register_view.dart';
import 'package:project_flutter_getx_application/app/module/home/home_binding.dart';
import 'package:project_flutter_getx_application/app/module/home/home_view.dart';
import 'package:project_flutter_getx_application/app/module/post/post_binding.dart';
import 'package:project_flutter_getx_application/app/module/post/post_view.dart';
import 'package:project_flutter_getx_application/app/module/post/repository/post_repository_impl.dart';
import 'package:project_flutter_getx_application/app/module/splash/splash_binding.dart';
import 'package:project_flutter_getx_application/app/module/splash/splash_view.dart';

import 'app/module/post/repository/post_repository.dart';

Future<void> main() async {
  await GetStorage.init();
  Get.lazyPut<ApiNetworkService>(() => ApiNetworkServiceImpl(), fenix: true);
  Get.lazyPut<AuthRepository>(() => AuthRepositoryImpl(), fenix: true);
  Get.lazyPut<PostRepository  >(() => PostRepositoryImpl(), fenix: true);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Getx Design pattern',
      theme: ThemeData(

        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
     initialRoute: "/",
     //generate route page
     getPages: [
       GetPage(name: "/", page: ()=> SplashView(), binding: SplashBinding(), transition: Transition.leftToRight),
       GetPage(name: "/home", page: ()=> HomeView(), binding: HomeBinding(), transition: Transition.leftToRight),
       GetPage(name: "/login", page: ()=> LoginView(), binding: LoginBinding(), transition: Transition.leftToRight),
       GetPage(name: "/register", page: ()=> RegisterView(), binding: RegisterBinding(), transition: Transition.leftToRight),
       GetPage(name: "/posts", page: ()=> PostView(), binding: PostBinding(), transition: Transition.leftToRight)
     ]
    );

  }
}


