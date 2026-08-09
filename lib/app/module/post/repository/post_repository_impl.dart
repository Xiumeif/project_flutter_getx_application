import 'dart:convert';

import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:project_flutter_getx_application/app/module/post/repository/post_repository.dart';

import '../../../cores/constants/constant_url.dart';
import '../../../cores/models/network/api_network_service.dart';
import '../../../cores/models/post/Content.dart';
import '../../../cores/models/post/PostResponse.dart';

class PostRepositoryImpl extends PostRepository{
  final apiNetworkService = Get.find<ApiNetworkService>();
  @override
  Future<List<Content>> getAllPost({
    String? page,
    String? limit,
    String? status}) async {
    List<Content> list  =[];
    var responseBody = await apiNetworkService.get(
        "${ConstantUri.listPostPath}?page=${page ?? 0}&size=${limit ?? 10}&status=${status ?? 'ACT'}"
    );
    if(responseBody != null){
      PostResponse postResponse = PostResponse.fromJson(jsonDecode(responseBody));
      if(postResponse.data != null && postResponse.data!.content!.isNotEmpty){
        list = postResponse.data!.content?? [];
      }
    }
    return list;
  }
}