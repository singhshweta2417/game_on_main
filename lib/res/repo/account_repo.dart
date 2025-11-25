import 'package:flutter/foundation.dart';
import 'package:game_on/helper/network/base_api_services.dart';
import 'package:game_on/helper/network/network_api_services.dart';
import 'package:game_on/res/api_urls.dart';

class AccountRepository {
  final BaseApiServices _apiServices = NetworkApiServices();

  Future<dynamic> addAccountApi(dynamic data) async {
    try {
      dynamic response =
          await _apiServices.getPostApiResponse(ApiUrl.addacount, data);
      return response;
    } catch (e) {
      if (kDebugMode) {
        print('Error occurred during addAccountApi: $e');
      }
      rethrow;
    }
  }

  Future<dynamic> accountViewApi(dynamic data) async {
    try {
      dynamic response =
          await _apiServices.getGetApiResponse(ApiUrl.accountView + data);
      return response;
    } catch (e) {
      if (kDebugMode) {
        print('Error occurred during accountViewApi: $e');
      }
      rethrow;
    }
  }
}
