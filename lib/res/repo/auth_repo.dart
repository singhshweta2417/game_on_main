import 'package:flutter/foundation.dart';
import 'package:game_on/helper/network/base_api_services.dart';
import 'package:game_on/helper/network/network_api_services.dart';
import 'package:game_on/res/api_urls.dart';

class AuthRepository {
  final BaseApiServices _apiServices = NetworkApiServices();

  ///SentOtpApi
  Future<dynamic> sentOtpApi(dynamic data) async {
    try {
      dynamic response = await _apiServices
          .getGetApiResponse('${ApiUrl.sendOtp}mode=live&digit=4&mobile=$data');
      return response;
    } catch (e) {
      if (kDebugMode) {
        print('Error occurred during sentOtpApi: $e');
      }
      rethrow;
    }
  }

  ///VerifyOtpApi
  Future<dynamic> verifyOtpApi(dynamic phoneNumber, dynamic data) async {
    try {
      dynamic response = await _apiServices
          .getGetApiResponse('${ApiUrl.verifyOtp}$phoneNumber&otp=$data');
      return response;
    } catch (e) {
      if (kDebugMode) {
        print('Error occurred during verifyOtpApi: $e');
      }
      rethrow;
    }
  }

  ///RegisterApi
  Future<dynamic> registerApi(dynamic data) async {
    try {
      dynamic response =
          await _apiServices.getPostApiResponse(ApiUrl.register, data);
      return response;
    } catch (e) {
      if (kDebugMode) {
        print('Error occurred during registerApi: $e');
      }
      rethrow;
    }
  }

  ///LoginApi
  Future<dynamic> loginApi(dynamic data) async {
    try {
      dynamic response =
          await _apiServices.getPostApiResponse(ApiUrl.login, data);
      return response;
    } catch (e) {
      if (kDebugMode) {
        print('Error occurred during loginApi: $e');
      }
      rethrow;
    }
  }

  ///ForgetPassword
  Future<dynamic> forgetPassApi(dynamic data) async {
    try {
      dynamic response =
          await _apiServices.getPostApiResponse(ApiUrl.forgetPasswordUrl, data);
      return response;
    } catch (e) {
      if (kDebugMode) {
        print('Error occurred during forgetPassApi: $e');
      }
      rethrow;
    }
  }

  ///Change Password
  Future<dynamic> changePasswordApi(dynamic data) async {
    try {
      dynamic response =
      await _apiServices.getPostApiResponse(ApiUrl.changePasswordApi, data);
      return response;
    } catch (e) {
      if (kDebugMode) {
        print('Error occurred during changePasswordApi: $e');
      }
      rethrow;
    }
  }

}
