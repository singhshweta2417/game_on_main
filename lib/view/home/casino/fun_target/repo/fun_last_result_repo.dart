import 'package:flutter/foundation.dart';
import 'package:game_on/helper/network/base_api_services.dart';
import 'package:game_on/helper/network/network_api_services.dart';
import 'package:game_on/view/home/casino/fun_target/model/fun_last_result_model.dart';
import 'package:game_on/view/home/casino/fun_target/res/fun_target_api_urls.dart';

class FunLastResultRepository {
  final BaseApiServices _apiServices = NetworkApiServices();

  Future<FunLastResultModel> funLastResultApi() async {
    try {
      dynamic response = await _apiServices.getGetApiResponse(
          FunTargetApiUrls.lastResultApiUrl);
      return FunLastResultModel.fromJson(response);
    } catch (e) {
      if (kDebugMode) {
        print('Error occurred during funLastResultApi: $e');
      }
      rethrow;
    }
  }
}