import 'package:project_flutter_getx_application/app/cores/models/auth/LoginRequest.dart';
import 'package:project_flutter_getx_application/app/cores/models/auth/LoginResponse.dart';

abstract class ApiNetworkService {
  Future<LoginResponse> login(LoginRequest req);
  Future<bool> refreshToken();
  Future<dynamic> get(String uri);
}