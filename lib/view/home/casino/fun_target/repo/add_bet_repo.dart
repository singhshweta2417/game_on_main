
import 'package:flutter/foundation.dart';
import 'package:game_on/helper/network/base_api_services.dart';
import 'package:game_on/helper/network/network_api_services.dart';
import 'package:game_on/view/home/casino/fun_target/res/fun_target_api_urls.dart';

class AddBetRepository {
  final BaseApiServices _apiServices = NetworkApiServices();

  Future<dynamic> addBetApi(dynamic data) async {
    try {
      dynamic response = await _apiServices.getPostApiResponse(
          FunTargetApiUrls.addBetApiUrl, data);
      return response;
    } catch (e) {
      if (kDebugMode) {
        print('Error occurred during addBetApi: $e');
      }
      rethrow;
    }
  }

}
