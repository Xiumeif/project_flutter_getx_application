import 'package:get/get.dart';
import 'package:project_flutter_getx_application/app/module/post/post_controller.dart';
import 'package:project_flutter_getx_application/app/module/post/repository/post_repository.dart';
import 'package:project_flutter_getx_application/app/module/post/repository/post_repository_impl.dart';

class PostBinding extends Bindings{
  @override
  void dependencies() {
    Get.lazyPut<PostRepository>(() => PostRepositoryImpl());
    Get.lazyPut(()=> PostController());
  }
}