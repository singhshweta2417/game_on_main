import 'package:flutter/foundation.dart';
import 'package:game_on/helper/network/base_api_services.dart';
import 'package:game_on/helper/network/network_api_services.dart';
import 'package:game_on/view/home/casino/seven_up_down_new/7_up_model/jackpot_win_popup_model.dart';
import 'package:game_on/view/home/casino/seven_up_down_new/res/seven_up_api.dart';

class SevenUpPopUpRepository {
  final BaseApiServices _apiServices = NetworkApiServices();
  Future<SevenUpWinPopupModel> winAmountSevenUpApi(
      dynamic userId, dynamic period, dynamic gameid) async {
    final data = {
      "userid": userId,
      "game_id": gameid,
      "game_no": period.toString()
    };
    try {
      dynamic response = await _apiServices.getPostApiResponse(
          ApiUrl7Up.winPopupSevenUp, data);
      return SevenUpWinPopupModel.fromJson(response);
    } catch (e) {
      if (kDebugMode) {
        print('Error occurred during winAmountSevenUp Api: $e');
      }
      rethrow;
    }
  }
}
