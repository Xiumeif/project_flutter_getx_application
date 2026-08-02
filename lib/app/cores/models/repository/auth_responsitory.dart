import 'package:project_flutter_getx_application/app/cores/models/auth/LoginResponse.dart';

abstract class AuthRepository {
  Future<LoginResponse> login({String? username, String? password});
}