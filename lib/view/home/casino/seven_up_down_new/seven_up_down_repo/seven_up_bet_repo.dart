import 'package:flutter/foundation.dart';
import 'package:game_on/helper/network/base_api_services.dart';
import 'package:game_on/helper/network/network_api_services.dart';
import 'package:game_on/view/home/casino/seven_up_down_new/res/seven_up_api.dart';

class SevenUpBetRepository {
  final BaseApiServices _apiServices = NetworkApiServices();

  Future<dynamic> sevenUpBet(
      dynamic userid, dynamic gameid, dynamic number, dynamic amount) async {
    Map data = {
      "userid": userid,
      "game_id": gameid,
      "number": number,
      "amount": amount,
    };
    try {
      dynamic response = await _apiServices.getPostApiResponse(
          ApiUrl7Up.betPlacedSevenUp, data);
      return response;
    } catch (e) {
      if (kDebugMode) {
        print('Error occurred during SevenUp Bet: $e');
      }
      rethrow;
    }
  }
}
