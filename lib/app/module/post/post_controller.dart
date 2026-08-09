import 'package:get/get.dart';
import 'package:project_flutter_getx_application/app/cores/models/post/Content.dart';
import 'package:project_flutter_getx_application/app/module/post/repository/post_repository.dart';

class PostController extends GetxController{
  final postRepository = Get.find<PostRepository>();
  var loading = false.obs;
  var list = <Content>[].obs;
  @override
  void onInit() {
    getAllPost();
    super.onInit();
  }
  Future<void> getAllPost() async{
    loading.value = true;
    var response = await postRepository.getAllPost();
    if(response.isNotEmpty){
      list.value = response;
    }
    loading.value = false;
}
}