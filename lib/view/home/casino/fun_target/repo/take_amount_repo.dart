import 'package:flutter/foundation.dart';
import 'package:game_on/helper/network/base_api_services.dart';
import 'package:game_on/helper/network/network_api_services.dart';
import 'package:game_on/view/home/casino/fun_target/res/fun_target_api_urls.dart';

class TakeAmountRepository {
  final BaseApiServices _apiServices = NetworkApiServices();

  Future<dynamic> takeAmountApi(dynamic data) async {
    try {
      dynamic response = await _apiServices.getPostApiResponse(
          FunTargetApiUrls.takeAmount, data);
      return response;
    } catch (e) {
      if (kDebugMode) {
        print('Error occurred during takeAmountApi: $e');
      }
      rethrow;
    }
  }
}
