import 'dart:convert';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:project_flutter_getx_application/app/cores/constants/constant_url.dart';
import 'package:project_flutter_getx_application/app/cores/models/auth/LoginRequest.dart';
import 'package:project_flutter_getx_application/app/cores/models/auth/LoginResponse.dart';
import 'package:project_flutter_getx_application/app/cores/models/auth/RefreshTokenRequest.dart';
import 'package:project_flutter_getx_application/app/cores/models/network/api_network_service.dart';
import 'package:http/http.dart' as httpClient;
import 'package:project_flutter_getx_application/app/data/access_token.dart';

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
    if (response.statusCode == 401) {
      return loginResponse;
    }

    //Mapping response
    if (response.statusCode == 200) {
      loginResponse = LoginResponse.fromJson(jsonDecode(response.body));
    }
    return loginResponse;
  }

  @override
  Future<bool> refreshToken() async {
    var url = Uri.parse(ConstantUri.refreshPath);

    //call to api
    var response = await httpClient.post(
      url,
      body: jsonEncode(
        RefreshTokenRequest(refreshToken: AccessToken.getRefreshToken()),
      ),
      headers: headers,
    );

    //Check condition status code
    if (response.statusCode == 401) {
      AccessToken.removeToken();
      Get.offNamed("/login");
      return false;
    }

    //Mapping response
    if (response.statusCode == 200) {
      var loginResponse = LoginResponse.fromJson(jsonDecode(response.body));
      AccessToken.saveToken(
        token: loginResponse.accessToken,
        refresh: loginResponse.refreshToken,
        username: loginResponse.user?.username,
      );
    }
    return true;
  }

  @override
  Future<dynamic> get(String uri) async {
    dynamic responseBody;
    // Url
    var url = Uri.parse(uri);
    //call to api
    headers["Authorization"] = "Bearer ${AccessToken.getToken()}";
    var response = await httpClient.get(url, headers: headers);
    if (response.statusCode == 200) {
      responseBody = response.body;
    }
    if (response.statusCode == 401) {
      if (await refreshToken() == true) {
        headers["Authorization"] = "Bearer ${AccessToken.getToken()}";
        var retryResponse = await httpClient.get(url, headers: headers);
        if (response.statusCode == 200) {
          responseBody = retryResponse.body;
        }
      }
    }
    return responseBody;
  }
}
