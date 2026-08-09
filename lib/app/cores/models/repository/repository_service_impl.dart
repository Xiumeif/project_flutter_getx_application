import 'package:get/get.dart';
import 'package:project_flutter_getx_application/app/cores/models/auth/LoginRequest.dart';
import 'package:project_flutter_getx_application/app/cores/models/auth/LoginResponse.dart';
import 'package:project_flutter_getx_application/app/cores/models/network/api_network_service.dart';
import 'package:project_flutter_getx_application/app/cores/models/repository/auth_responsitory.dart';

class AuthRepositoryImpl extends AuthRepository {
  final apiNetworkService = Get.find<ApiNetworkService>();
  @override
  Future<LoginResponse> login({String? username, String? password}) async {
    LoginRequest request = LoginRequest(
      phoneNumber: username,
      password: password,
    );
    return await apiNetworkService.login(request);
  }
}
