import 'package:flutter/foundation.dart';
import 'package:game_on/helper/network/base_api_services.dart';
import 'package:game_on/helper/network/network_api_services.dart';
import 'package:game_on/model/withdraw_history_model.dart';
import 'package:game_on/res/api_urls.dart';

class WithdrawRepository {
  final BaseApiServices _apiServices = NetworkApiServices();

  Future<WithdrawModel> withdrawHistoryApi() async {
    try {
      dynamic response =
          await _apiServices.getGetApiResponse(ApiUrl.withdrawHistory);
      return WithdrawModel.fromJson(response);
    } catch (e) {
      if (kDebugMode) {
        print('Error occurred during withdrawHistoryApi: $e');
      }
      rethrow;
    }
  }
}
