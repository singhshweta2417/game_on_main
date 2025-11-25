import 'package:flutter/foundation.dart';
import 'package:game_on/helper/network/base_api_services.dart';
import 'package:game_on/helper/network/network_api_services.dart';
import 'package:game_on/view/home/casino/seven_up_down_new/7_up_model/jackpot_game_history_model.dart';
import 'package:game_on/view/home/casino/seven_up_down_new/res/seven_up_api.dart';

class SevenUpGameHistoryRepository {
  final BaseApiServices _apiServices = NetworkApiServices();
  Future<SevenUpGameHistoryModel> sevenUpGameHistoryApi(
      context, dynamic userid, dynamic gameid) async {
    final data = {"userid": userid, "game_id": gameid};
    try {
      dynamic response = await _apiServices.getPostApiResponse(
          ApiUrl7Up.gameHistorySevenUp, data);
      return SevenUpGameHistoryModel.fromJson(response);
    } catch (e) {
      if (kDebugMode) {
        print('Error occurred during SevenUp game history api: $e');
      }
      rethrow;
    }
  }
}
