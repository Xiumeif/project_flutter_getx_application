import 'dart:convert';

import 'package:project_flutter_getx_application/app/cores/constants/constant_url.dart';
import 'package:project_flutter_getx_application/app/cores/models/network/api_network_service.dart';
import 'package:project_flutter_getx_application/app/cores/models/post/Content.dart';
import 'package:get/get.dart';
import 'package:project_flutter_getx_application/app/cores/models/post/PostResponse.dart';

abstract class PostRepository {
  Future<List<Content>> getAllPost({
    String? page,
    String? limit,
    String? status,
  });
}
