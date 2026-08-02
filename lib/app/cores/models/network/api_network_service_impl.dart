import 'dart:convert';
import 'package:project_flutter_getx_application/app/cores/constants/constant_url.dart';
import 'package:project_flutter_getx_application/app/cores/models/auth/LoginRequest.dart';
import 'package:project_flutter_getx_application/app/cores/models/auth/LoginResponse.dart';
import 'package:project_flutter_getx_application/app/cores/models/network/api_network_service.dart';
import 'package:http/http.dart' as httpClient;

class ApiNetworkServiceImpl extends ApiNetworkService {
  var headers = {"Content-Type": "application/json"};
  @override
  Future<LoginResponse> login(LoginRequest req) async {
    LoginResponse loginResponse = LoginResponse();
    // Url
    var url = Uri.parse(ConstantUri.loginPath);

    //call to api
    var response = await httpClient.post(
      url,
      body: jsonEncode(req.toJson()),
      headers: headers,
    );
    if(response.statusCode == 401){
      return loginResponse;
    }

    //Mapping response
    if(response.statusCode == 200){
      loginResponse = LoginResponse.fromJson(jsonDecode(response.body));
    }
    return loginResponse;
  }
}
